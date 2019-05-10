From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.7 -> 0.5.8
Date: Fri, 10 May 2019 13:22:26 +0000
Message-ID: <60539.rc282880974@nixpkgs.nixlore.dev>
In-Reply-To: <60539.rc282879517@nixpkgs.nixlore.dev>
References: <60539@nixpkgs.nixlore.dev> <60539.rc282879517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60539#discussion_r282880974
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -42,13 +40,33 @@ stdenv.mkDerivation {
> [...]
> +  buildInputs = [ boost ] ++ stdenv.lib.optionals z3Support [ z3 ];
> +  checkInputs = [ ncurses python2 ];
> +
> +  # Test fails on darwin for unclear reason
> +  doCheck = stdenv.hostPlatform.isLinux;
> +
> +  checkPhase = ''
> +    for dir in $(find . -type d);

Also this raises the [shellcheck SC2044 warning](https://github.com/koalaman/shellcheck/wiki/SC2044).
