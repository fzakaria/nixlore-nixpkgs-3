From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 04:34:46 +0000
Message-ID: <64319.rc300538286@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc300512918@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc300512918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300538286
X-GitHub-Login: thomasjm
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

@teto I already use `srcs` in this derivation. 

It looks like the `fcitx` example you mentioned copies some data (not code) around in the `prePatch` phase. Copying source repos around in the patch phase doesn't seem appropriate though. The manual says "the unpack phase is responsible for unpacking the source code of the package" and that's exactly what I'm doing.

It would be nice to get rid of the custom `unpackPhase`, but going with the default produces the error `unpacker produced multiple directories` (and the directories also don't end up with the desired names).
