From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix 3 warnings in nixos/tests
Date: Thu, 14 Feb 2019 23:26:19 +0000
Message-ID: <55547.rc257054942@nixpkgs.nixlore.dev>
In-Reply-To: <55547.rc256973687@nixpkgs.nixlore.dev>
References: <55547@nixpkgs.nixlore.dev> <55547.rc256973687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55547#discussion_r257054942
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
> @@ -45,7 +45,7 @@ with pkgs.lib;
>        {
>          services.gitea.enable = true;
>          services.gitea.database.type = "postgres";
> -        services.gitea.database.password = "secret";
> +        services.gitea.database.passwordFile = pkgs.writeText "db-password" "secret";

I understand the educational concern, but this is done in plenty of places in tests already. Grepping for pkgs.writeText:

```
ldap.nix:      environment.etc."nslcd.rootpwmodpw".source = pkgs.writeText "rootpwmodpw" dbAdminPwd;
ldap.nix:      environment.etc."ldap/bind.password".source = pkgs.writeText "password" dbAdminPwd;
ssh-keys.nix:{ snakeOilPrivateKey = pkgs.writeText "privkey.snakeoil" ''
borgbackup.nix:  privateKey = pkgs.writeText "id_ed25519" ''
borgbackup.nix:  privateKeyAppendOnly = pkgs.writeText "id_ed25519" ''
nextcloud/with-postgresql-and-redis.nix:          dbpassFile = toString (pkgs.writeText "db-pass-file" ''
nextcloud/with-postgresql-and-redis.nix:          adminpassFile = toString (pkgs.writeText "admin-pass-file" ''
gitolite.nix:  adminPrivateKey = pkgs.writeText "id_ed25519" ''
gitolite.nix:  alicePrivateKey = pkgs.writeText "id_ed25519" ''
gitolite.nix:  bobPrivateKey = pkgs.writeText "id_ed25519" ''
```

Would you be fine with just adding a comment that says "don't do that in production"?
