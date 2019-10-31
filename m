From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: add dbus dependencies for gnome3 pinentry
Date: Thu, 31 Oct 2019 23:35:26 +0000
Message-ID: <72391.rc341406495@nixpkgs.nixlore.dev>
In-Reply-To: <72391.patch.7240566f74ff@nixpkgs.nixlore.dev>
References: <72391@nixpkgs.nixlore.dev> <72391.patch.7240566f74ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72391#discussion_r341406495
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -121,6 +121,8 @@ in
>        wantedBy = [ "sockets.target" ];
>      };
>  
> +    services.dbus.packages = mkIf (cfg.agent.pinentryFlavor == "gnome3") [pkgs.gcr];

```suggestion
    services.dbus.packages = mkIf (cfg.agent.pinentryFlavor == "gnome3") [ pkgs.gcr ];
```
