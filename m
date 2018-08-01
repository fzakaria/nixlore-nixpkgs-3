From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Put config builder into pkgs
Date: Wed, 01 Aug 2018 21:46:45 +0000
Message-ID: <44322.rc207042726@nixpkgs.nixlore.dev>
In-Reply-To: <44322.rc207035799@nixpkgs.nixlore.dev>
References: <44322@nixpkgs.nixlore.dev> <44322.rc207035799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44322#discussion_r207042726
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/config.nix b/pkgs/tools/package-management/nix/config.nix
> @@ -0,0 +1,69 @@
> +{ runtimeShell, writeReferencesToFile, runCommand
> +, nix, lib
> +}:
> +
> +{ cfg }:

If this is intended to be used outside of the module system it currently means that all config options must be defined, unlike with the module system there are no default values in this case.
Using instead `{ extraOptions ? '', maxJobs }:` etc. makes the arguments explicit and simplifies usage outside of nixos for options that make sense without a value.
