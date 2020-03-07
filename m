From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck: add manpage and docs
Date: Sat, 07 Mar 2020 14:11:50 +0000
Message-ID: <81877.rc389257395@nixpkgs.nixlore.dev>
In-Reply-To: <81877.patch.0bc0c10a78fa@nixpkgs.nixlore.dev>
References: <81877@nixpkgs.nixlore.dev> <81877.patch.0bc0c10a78fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81877#discussion_r389257395
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/shellcheck/default.nix b/pkgs/development/tools/shellcheck/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +    outputs = [ "bin" "man" "doc" "out" ];
> +
> +    phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
> +
> +    installPhase = ''
> +      install -Dm755 ${bin}/bin/shellcheck $bin/bin/shellcheck
> +      install -Dm644 README.md $doc/share/shellcheck/README.md

Would not it make more sense to just do this in `postInstall` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-common.nix?
