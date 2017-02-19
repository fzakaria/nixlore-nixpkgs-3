From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bundlerEnv: add platforms + support `gemspec`
Date: Sun, 19 Feb 2017 18:45:27 +0000
Message-ID: <23000.rc101925327@nixpkgs.nixlore.dev>
In-Reply-To: <23000.patch.7f6e8a1cd529@nixpkgs.nixlore.dev>
References: <23000@nixpkgs.nixlore.dev> <23000.patch.7f6e8a1cd529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23000#discussion_r101925327
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
> @@ -46,11 +46,20 @@ let
> [...]
> -    then (builtins.any (gemGroup: builtins.any (group: group == gemGroup) groups) attrs.groups)
> -    else true
> -  ) importedGemset);
> +  platformMatches = attrs: (
> +  !(attrs ? "platforms") ||
> +    builtins.any (platform:
> +      platform.engine == ruby.rubyEngine &&
> +        (!(platform ? "version") || platform.version == ruby.version.majMin)

a note to myself: make sure these are the right version that are being matched. On MRI is't 1-1 but not on jruby for example.
