From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Tue, 05 Mar 2019 09:09:37 +0000
Message-ID: <56265.rc262404355@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r262404355
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
> @@ -119,6 +119,10 @@ in
>      };
>      users.groups.vault.gid = config.ids.gids.vault;
>  
> +    systemd.tmpfiles.rules = optional (cfg.storagePath != null) [

```suggestion
    systemd.tmpfiles.rules = lib.mkIf (cfg.storagePath != null) [
```
just bikeshedding
