From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: wait for udev to settle before starting networkd
Date: Mon, 23 Apr 2018 10:08:06 +0000
Message-ID: <39340.rc183340465@nixpkgs.nixlore.dev>
In-Reply-To: <39340.rc183332451@nixpkgs.nixlore.dev>
References: <39340@nixpkgs.nixlore.dev> <39340.rc183332451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39340#discussion_r183340465
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -712,6 +712,9 @@ in
>      systemd.services.systemd-networkd = {
>        wantedBy = [ "multi-user.target" ];
>        restartTriggers = map (f: f.source) (unitFiles);
> +      # prevent race condition with interface renaming (#39069)
> +      requires = [ "systemd-udev-settle.service" ];
> +      after = [ "systemd-udev-settle.service" ];

Instead of using `systemd-udev-settle`, we could add 
```serviceConfig.ExecStartPre="${systemd.package}/bin/udevadm settle -t 10"; ```
directly to `systemd-networkd` to use a shorter timeout than the default 120s. I guess 10s will be enough to get interface renaming done...  ( on a real system, but on hydra you never know).
