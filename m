From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: allow dummy conf file to be overridden
Date: Sun, 05 Aug 2018 09:11:59 +0000
Message-ID: <44238.rc207730110@nixpkgs.nixlore.dev>
In-Reply-To: <44238.rc207391385@nixpkgs.nixlore.dev>
References: <44238@nixpkgs.nixlore.dev> <44238.rc207391385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44238#discussion_r207730110
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -214,12 +214,9 @@ in
> [...]
> -          { source =
> -              if cfg.enable then configFile
> -              else pkgs.writeText "smb-dummy.conf" "# Samba is disabled.";
> -            target = "samba/smb.conf";
> -          };
> +        environment.etc."samba/smb.conf".source =
> +          if cfg.enable then configFile
> +          else mkOptionDefault (pkgs.writeText "smb-dummy.conf" "# Samba is disabled.");

@jfrankenau What is your `environment.etc."samba/smb.conf"` configuration when you get that error? Maybe you are using the `text` attribute?

Using `mkOptionDefault` here is necessary because the `etc.nix` module uses `mkDefault` to set the `source` field when the `text` field is provided:
https://github.com/NixOS/nixpkgs/blob/58384b1dd0363964ca4a85325b8609ecaca8c91e/nixos/modules/system/etc/etc.nix#L135-L137

That is, if you in this patch use `mkDefault`, have `cfg.enable == false`, and you set
```
environment.etc."samba/smb.conf".text = "blah";
```
then both this code and the code in `etc.nix` will attempt to set the option value at the `mkDefault` priority level.

With `mkOptionDefault` the priorities work out better, if you don't provide a text then the code in `etc.nix` will not trigger and your `source` field will remain intact. The used can also override `source` easily (without using `mkForce`) since the default priority is greater than the option default one. The user can also override the file content using the `text` field since the default priority (set by `etc.nix`) will override the option default priority in this file.

Admittedly, it's not entirely straight-forward but works out for the best in the end 🙂
