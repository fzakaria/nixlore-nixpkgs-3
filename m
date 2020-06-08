From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: enable sandbox mode
Date: Mon, 08 Jun 2020 15:14:07 +0000
Message-ID: <87833.rc436785551@nixpkgs.nixlore.dev>
In-Reply-To: <87833.rc435850821@nixpkgs.nixlore.dev>
References: <87833@nixpkgs.nixlore.dev> <87833.rc435850821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87833#discussion_r436785551
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -482,6 +479,35 @@ in
> [...]
> +          # User and group
> +          User = cfg.user;
> +          Group = "mysql";
> +          # Runtime directory and mode
> +          RuntimeDirectory = "mysqld";
> +          RuntimeDirectoryMode = "0755";
> +          # Access write directories
> +          ReadWritePaths = [ cfg.dataDir ];

Strict mode is safer.
To work, the user does not need to change anything in his configuration.

`If set to "strict" the entire file system hierarchy is mounted read-only, except for the API file system subtrees /dev, /proc and /sys (protect these directories using PrivateDevices=, ProtectKernelTunables=, ProtectControlGroups=). This setting ensures that any modification of the vendor-supplied operating system (and optionally its configuration, and local mounts) is prohibited for the service. It is recommended to enable this setting for all long-running services, unless they are involved with system updates or need to modify the operating system in other ways. If this option is used, ReadWritePaths= may be used to exclude specific directories from being made read-only.`
