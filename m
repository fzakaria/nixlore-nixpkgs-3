From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Tue, 22 Dec 2026 08:59:34 +0000
Message-ID: <600487.rc5014389973@nixpkgs.nixlore.dev>
In-Reply-To: <600487.rc4984927044@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev> <600487.rc4984927044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#discussion_r5014389973
X-GitHub-Login: Kruemmelspalter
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

Sorry, I haven't really had time to look at this fet because I've been helping beild up 40C3. I will look into it in the following days. From a first skim, the lib.doRename solution seems like the best middleground; i think i was looking for a funkction pretty much like that ^^
