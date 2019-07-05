From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 19:30:59 +0000
Message-ID: <64319.rc300780095@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc300778005@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc300778005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300780095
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

Of course `cmake` goes to `nativeBuildInputs` too.
