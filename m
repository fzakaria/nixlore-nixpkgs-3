From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 19:29:58 +0000
Message-ID: <64319.rc300779924@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc300778155@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc300778155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300779924
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    mkdir -p llvm/tools/cling && cp -r "$clingSrc/." llvm/tools/cling
> +    mkdir -p llvm/tools/clang && cp -r "$clangSrc/." llvm/tools/clang
> +
> +    runHook postUnpack
> +  '';
> +
> +  buildInputs = [python wget cacert git cmake llvm libffi makeWrapper];
> +  propagatedBuildInputs = [ ncurses zlib ];

You're right, several of the build inputs are probably vestigial. Let me try removing them and rebuilding.
