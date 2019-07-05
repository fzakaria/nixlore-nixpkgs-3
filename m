From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 19:19:55 +0000
Message-ID: <64319.rc300778005@nixpkgs.nixlore.dev>
In-Reply-To: <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300778005
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    chmod u+w llvm/tools
> +    mkdir -p llvm/tools/cling && cp -r "$clingSrc/." llvm/tools/cling
> +    mkdir -p llvm/tools/clang && cp -r "$clangSrc/." llvm/tools/clang
> +
> +    runHook postUnpack
> +  '';
> +
> +  buildInputs = [python wget cacert git cmake llvm libffi makeWrapper];

`makeWrapper` needs to go to `nativeBuildInputs`. `git` and `python` probably also need to go to `nativeBuildInputs`.
You probably don't need `wget` or `cacert` to build this. It's a bit strange that you need to depend on `llvm` here.
