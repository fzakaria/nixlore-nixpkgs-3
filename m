From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Fri, 10 May 2019 22:31:49 +0000
Message-ID: <61114.rc283060644@nixpkgs.nixlore.dev>
In-Reply-To: <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r283060644
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/with-packages/default.nix b/pkgs/development/ruby-modules/with-packages/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      buildRubyGem (functions.composeGemAttrs ruby gems name attrs)
> +  ) (import ../../../top-level/ruby-packages.nix);
> +
> +  withPackages = selector:
> +    let
> +      selected = selector gems;
> +      gemEnv = buildEnv { name = "ruby-gems"; paths = selected; };
> +      wrappedRuby = stdenv.mkDerivation {

using `runCommand` here would make the builds a bit faster
