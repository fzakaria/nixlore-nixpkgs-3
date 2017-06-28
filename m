From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Wed, 28 Jun 2017 22:40:13 +0000
Message-ID: <25980.rc124674668@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.0641253ae66d@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.0641253ae66d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r124674668
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +          require 'rubygems'
> +          require 'bundler/setup'
> +        '';
> +        in stdenv.mkDerivation {
> +          name = "${pname}-interactive-environment";
> +          nativeBuildInputs = [ wrappedRuby basicEnv ];
> +          shellHook = ''
> +            export OLD_IRBRC="$IRBRC"

Useless quotes.
