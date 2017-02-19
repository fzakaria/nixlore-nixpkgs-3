From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bundlerEnv: add platforms + support `gemspec`
Date: Sun, 19 Feb 2017 18:56:58 +0000
Message-ID: <23000.rc101925579@nixpkgs.nixlore.dev>
In-Reply-To: <23000.patch.7f6e8a1cd529@nixpkgs.nixlore.dev>
References: <23000@nixpkgs.nixlore.dev> <23000.patch.7f6e8a1cd529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23000#discussion_r101925579
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
> @@ -67,25 +76,56 @@ let
> [...]
> +    if gemAttrs.type == "path" then pathDerivation gemAttrs
> +    else buildRubyGem gemAttrs);
> +
> +  gems = lib.flip lib.mapAttrs configuredGemset (name: attrs: buildGem name attrs);
> +
> +  maybeCopyAll = main: if main == null then "" else copyIfUseGemspec main;
> +
> +  copyIfUseGemspec = { usesGemspec ? false, ...}@main:

This is also true in the cases where `gem "name", path: "some/dir"` is being used. I think we can make the assumption that the path should be under the same folder.
