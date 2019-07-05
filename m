From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 14:36:05 +0000
Message-ID: <64319.rc300708257@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc300512918@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc300512918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300708257
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/cling.nix b/pkgs/applications/science/misc/root/cling.nix
> @@ -0,0 +1,56 @@
> [...]
> +    if [[ $curSrc == *"clang"* ]]; then
> +      cp -r $curSrc ./all/clang
> +    elif [[ $curSrc == *"llvm"* ]]; then
> +      cp -r $curSrc ./all/llvm
> +    else
> +      cp -r $curSrc ./all/cling
> +    fi
> +  '';

Using this override for `unpackCmd` has one downside that this will not handle tarballs properly. Also it looks only at $srcs, which makes the source overrides slightly less direct:
`cling.overrideAttrs (old: { clingSrc = ./cling; })` will not work, it would require `cling.overrideAttrs (old: rec { clingSrc = ./cling; srcs = [ clingSrc old.llvmSrc old.clangSrc ]; })`
I would just override unpackPhase with something like:
```
unpackPhase = ''
  runHook preUnpack

  cp -r "$llvmSrc" llvm/
  cp -r "$clingSrc" llvm/tools/cling
  cp -r "$clangSrc" llvm/tools/clang

  runHook postUnpack
'';
```
This, however, doesn't solve the tarball issue, which is much harder and not as significant.
