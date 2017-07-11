From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jruby: changes to make it possible to use in development environment
Date: Tue, 11 Jul 2017 14:58:41 +0000
Message-ID: <27273.rc126714984@nixpkgs.nixlore.dev>
In-Reply-To: <27273.rc126684448@nixpkgs.nixlore.dev>
References: <27273@nixpkgs.nixlore.dev> <27273.rc126684448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27273#discussion_r126714984
X-GitHub-Login: asppsa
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

I don't really understand `passthru` very well, but my understanding was that variables go in there so that they can be changed without requiring a rebuild.  However, the `gemPath` (which depends on `rubyEngine`) is used in the `installPhase`, so it doesn't seem to fit that requirement.  Happy to make this change though if you think it best.
