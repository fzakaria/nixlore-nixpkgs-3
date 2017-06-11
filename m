From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-daemon: Add CPU and IO weight options
Date: Sun, 11 Jun 2017 23:25:02 +0000
Message-ID: <26520.rc121294366@nixpkgs.nixlore.dev>
In-Reply-To: <26520.patch.e051f437758b@nixpkgs.nixlore.dev>
References: <26520@nixpkgs.nixlore.dev> <26520.patch.e051f437758b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26520#discussion_r121294366
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -725,6 +725,8 @@ in
>  
>        "systemd/system.conf".text = ''
>          [Manager]
> +        DefaultCPUAccounting=yes
> +        DefaultBlockIOAccounting=yes

`BlockIOAccounting` refers to the legacy cgroup hierarchy (while `IOWeight` used above belongs to the unified hierarchy).

The way I read the manual, this is strictly redundant: enabling a type of resource control for one unit is said to imply enabling it for the slice it runs in and all parent slices.
