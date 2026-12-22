From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Tue, 22 Dec 2026 00:36:27 +0000
Message-ID: <600487.rc5009987219@nixpkgs.nixlore.dev>
In-Reply-To: <600487.rc4984927044@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev> <600487.rc4984927044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#discussion_r5009987219
X-GitHub-Login: h7x4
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

Hmm, that's unfortunate.

[`lib.mkRenamedOptionModule` is built on a lower level function named `lib.doRename`](https://noogle.dev/f/lib/mkRenamedOptionModule/#implementation). If you still like the automatic renaming solution better, you could swap out the imports in the other suggestion for something like this:

```nix
imports = lib.mapAttrsToList (old: new: lib.doRename {
  from = [ "global" old ];
  to = [ "global" ] ++ new;
  visible = false;
  warn = false;
  use = lib.id;
}) renames;
```

That would essentially let you both disable the eval traces, and configure the rename not to add anything to the submodule's `warnings`.

But feel free to just mark both comments as resolved if you don't want to deal with it :)
