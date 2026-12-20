From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Sun, 20 Dec 2026 17:10:24 +0000
Message-ID: <600487.rc4994075069@nixpkgs.nixlore.dev>
In-Reply-To: <600487.rc4984927044@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev> <600487.rc4984927044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#discussion_r4994075069
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
> @@ -10,7 +10,67 @@ let
> [...]
> +      attrsToList renames
> +    );
> +  removeAttrsNested =
> +    paths: attrs:
> +    lib.filterAttrsRecursive (_: v: v != null) (
> +      lib.mapAttrsRecursive (path: value: if builtins.elem path paths then null else value) attrs
> +    );
> +  configFile = format.generate "tuwunel.toml" (removeAttrsNested pathsToRemove cfg.settings);

I'm going to try to summarize this change proposals in my own words.  Please correct me if I'm wrong.

The smaller diff from earlier used [`mkRenamedOptionsModule`](https://noogle.dev/f/lib/mkRenamedOptionModule/) to create a bunch of options under `settings` that have the **old** names, but are automatically copied to the **new** names when specified.

The big diff directly above makes it so we remove the **old** names from the config.  Since the old config was just one level, we don't need anything recursive and can get away with just a `removeAttrs`.

Once both are applied, we are always left with a config in the new format (at least as far as the renamed options are concerned; there will likely be other options that weren't renamed).

I think this is an improvement.  I made the suggested changes to my repo, tested that passtru tests still pass, deployed to my aarch64 server, and manually checked that some old config names are being renamed and the ones that don't get renamed still work.
