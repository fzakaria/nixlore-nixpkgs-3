From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 27 Dec 2026 12:33:06 +0000
Message-ID: <594575.rc5066272863@nixpkgs.nixlore.dev>
In-Reply-To: <594575.patch.9ba2cabf6774@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev> <594575.patch.9ba2cabf6774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#discussion_r5066272863
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227123306.TEKx3JibWpKdnat8gHuGlv8t45n74t2JFrucwYRjSvE@z>

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -836,10 +858,13 @@ in
> [...]
> -      "/run/booted-system/kernel-modules/lib/modules/%v/modules.devname"
> -    ];
> +    systemd.services.kmod-static-nodes = {
> +      unitConfig.ConditionFileNotEmpty = [
> +        "" # required to unset the previous value!
> +        "/run/booted-system/kernel-modules/lib/modules/%v/modules.devname"
> +      ];
> +      serviceConfig.ExecSearchPath = lib.makeBinPath [ pkgs.kmod ];

perhaps, let's use `cfg.package.kmod` ?
