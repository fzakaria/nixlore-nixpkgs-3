From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Mon, 19 Nov 2018 21:17:12 +0000
Message-ID: <48423.rc234784495@nixpkgs.nixlore.dev>
In-Reply-To: <48423.patch.86db2f394cdc@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.patch.86db2f394cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r234784495
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
> @@ -0,0 +1,94 @@
> [...]
> +      wantedBy = ["multi-user.target"];
> +    }) cfg.filesystems;
> +    environment.etc = mapAttrs' (name: fs: nameValuePair "bees/${name}.conf" {
> +      mode = "0644";
> +      text = ''
> +        fs_spec=${fs.spec}
> +        bees_verbosity=${builtins.toString fs.verbosity}
> +        bees_db_size_mb=${builtins.toString fs.hashTableSizeMB}

`toString` is in global scope, no need for `builtins.`
