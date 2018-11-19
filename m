From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Mon, 19 Nov 2018 21:19:24 +0000
Message-ID: <48423.rc234785189@nixpkgs.nixlore.dev>
In-Reply-To: <48423.patch.86db2f394cdc@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.patch.86db2f394cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r234785189
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  options.services.beesd = {
> +    filesystems = mkOption {
> +      description = "BTRFS filesystems to run block-level deduplication on";
> +      default = { };
> +      example = literalExample {
> +        root = {
> +          spec = "LABEL=root";

Pretty sure this needs to be wrapped in a string literal for it to display correctly in the docs (`literalExample ''<nix code with newlines here>''`)
