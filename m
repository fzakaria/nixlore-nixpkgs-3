From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: refactor to generalize Erlang/OTP derivations
Date: Wed, 07 Jun 2017 23:34:53 +0000
Message-ID: <26381.rc120770357@nixpkgs.nixlore.dev>
In-Reply-To: <26381.patch.c9cb6403d3c7@nixpkgs.nixlore.dev>
References: <26381@nixpkgs.nixlore.dev> <26381.patch.c9cb6403d3c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26381#discussion_r120770357
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -0,0 +1,132 @@
> [...]
> +    + optionalString javacSupport "-javac"
> +    + optionalString odbcSupport "-odbc";
> +
> +  inherit src version;
> +
> +  buildInputs = [ perl gnum4 ncurses openssl autoconf libxslt libxml2 makeWrapper ]
> +    ++ optionals wxSupport wxPackages2
> +    ++ optional odbcSupport odbcPackages

use `optionals` since it's already a list, nested buildInputs work but it should be avoided
