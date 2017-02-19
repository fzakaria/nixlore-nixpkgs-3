From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bundlerEnv: add platforms + support `gemspec`
Date: Sun, 19 Feb 2017 19:32:03 +0000
Message-ID: <23000.rc101926484@nixpkgs.nixlore.dev>
In-Reply-To: <23000.rc101925557@nixpkgs.nixlore.dev>
References: <23000@nixpkgs.nixlore.dev> <23000.rc101925557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23000#discussion_r101926484
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
> @@ -67,25 +76,56 @@ let
> [...]
> +          name = attrs.gemName;
> +          version = attrs.version;
> +          outPath = attrs.path;
> +          outputs = [ "out" ];
> +          out = res;
> +          outputName = "out";
> +        };
> +    in res;

The problem being solved here is the use of gems that are on the local filesystem e.g. not in the nix store. So this wrapper is a kind of fake derivation to make that possible.

One thing I'm not sure how to do, but I think needs to be added is that these "derivations" need to taint their dependent - it can be used as a shell.nix, but there's no way it should be put into nixpkgs like this.

There's one exception here, and that's the mainGem, because its files (should) get copied into the nix store as part of gemfile-and-lockfile.
