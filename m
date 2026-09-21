From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-conduit: default database backend to rocksdb on 27.05 or later
Date: Mon, 21 Sep 2026 10:59:00 +0000
Message-ID: <475068.rc4061481448@nixpkgs.nixlore.dev>
In-Reply-To: <475068.patch.b5658a8f0a23@nixpkgs.nixlore.dev>
References: <475068@nixpkgs.nixlore.dev> <475068.patch.b5658a8f0a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475068#discussion_r4061481448
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260921105900.R5J4KW5jRuKWYepIx5b_CUw1HorcXKmmtUiMbSQqJHQ@z>

> diff --git a/nixos/modules/services/matrix/conduit.nix b/nixos/modules/services/matrix/conduit.nix
> @@ -106,8 +106,8 @@ in
>                "sqlite"
>                "rocksdb"
>              ];
> -            default = "sqlite";
> -            example = "rocksdb";
> +            default = if lib.versionAtLeast config.system.stateVersion "26.11" then "rocksdb" else "sqlite";
> +            defaultText = lib.literalExpression ''if lib.versionAtLeast config.system.stateVersion "26.11" then "rocksdb" else "sqlite"'';

what about adding a warning?

```nix
let 
   isUsingDefaultDB = cfg.global.database_backend.highestPrio >= lib.modules.defaultPriority;
in {
# ...
  config.warnings = lib.optional isUsingDefaultDB ''
   `global.database_backend` is currently not set and is defaulting to "${config.global.database_backend}".
      This default will change to "rocksdb" in NixOS 26.11.
      To silence this warning and keep your current behavior, explicitly set:
        global.database_backend = "sqlite";
  '';
}
```
