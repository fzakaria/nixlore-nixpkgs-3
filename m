From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-hybrid-graphics: fix race condition
Date: Sun, 12 Mar 2017 23:02:06 +0000
Message-ID: <21227.rc105571799@nixpkgs.nixlore.dev>
In-Reply-To: <21227.patch.689d8349aab7@nixpkgs.nixlore.dev>
References: <21227@nixpkgs.nixlore.dev> <21227.patch.689d8349aab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21227#discussion_r105571799
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amd-hybrid-graphics.nix b/nixos/modules/services/hardware/amd-hybrid-graphics.nix
> @@ -25,15 +25,22 @@
>        path = [ pkgs.bash ];
>        description = "Disable AMD Card";
>        after = [ "sys-kernel-debug.mount" ];
> -      requires = [ "sys-kernel-debug.mount" ];
> -      wantedBy = [ "multi-user.target" ];
> +      before = [ "systemd-vconsole-setup.service" "display-manager.service" ];

Hm, I'm a litt confused about the dependency graph here; previously this unit would be pulled in by the default target, but what pulls it in now?
