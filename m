From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/packagekit: make it not error out + test
Date: Wed, 24 Apr 2019 09:02:31 +0000
Message-ID: <60146.rc278023898@nixpkgs.nixlore.dev>
In-Reply-To: <60146.patch.1bc408ec3af8@nixpkgs.nixlore.dev>
References: <60146@nixpkgs.nixlore.dev> <60146.patch.1bc408ec3af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60146#discussion_r278023898
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/packagekit.nix b/nixos/modules/services/misc/packagekit.nix
> @@ -33,26 +34,24 @@ in
> [...]
> -      description = "PackageKit Daemon";
> -      wantedBy = [ "multi-user.target" ];
> -      serviceConfig.ExecStart = "${pkgs.packagekit}/libexec/packagekitd";
> -      serviceConfig.User = "root";
> -      serviceConfig.BusName = "org.freedesktop.PackageKit";
> -      serviceConfig.Type = "dbus";
> -    };
> +    systemd.packages = with pkgs; [ packagekit ];

We still need to override the `ExecStart` of said unit with
```
systemd.services.packagekit.serviceConfig.ExecStart = "${pkgs.packagekit}/libexec/packagekitd --backend ${cfg.backend}";
```
