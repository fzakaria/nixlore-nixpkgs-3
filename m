From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jruby: changes to make it possible to use in development environment
Date: Tue, 11 Jul 2017 13:16:19 +0000
Message-ID: <27273.rc126684448@nixpkgs.nixlore.dev>
In-Reply-To: <27273.patch.0383c0aa6be3@nixpkgs.nixlore.dev>
References: <27273@nixpkgs.nixlore.dev> <27273.patch.0383c0aa6be3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27273#discussion_r126684448
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
> @@ -18,12 +18,28 @@ stdenv.mkDerivation rec {
> [...]
> +       }
> +
> +       envHooks+=(addGemPath)
> +     EOF
>    '';
> 
> +  rubyEngine = "jruby";
> +  gemPath = "lib/${rubyEngine}/gems/${version}";

These need to be mover to the passthru as they are not used by the build but as attributes when passing the derivation around.
