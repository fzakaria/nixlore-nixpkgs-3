From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ZFS: Adding ZED configuration options
Date: Wed, 24 Jul 2019 09:25:08 +0000
Message-ID: <64306.rc306712984@nixpkgs.nixlore.dev>
In-Reply-To: <64306.rc304020087@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev> <64306.rc304020087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306#discussion_r306712984
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -376,7 +682,21 @@ in
> [...]
> +      environment.etc."zfs/zed.d/resilver_finish-notify.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/resilver_finish-notify.sh";
> +      environment.etc."zfs/zed.d/resilver_finish-start-scrub.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/resilver_finish-start-scrub.sh";
> +      environment.etc."zfs/zed.d/scrub_finish-notify.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/scrub_finish-notify.sh";
> +      environment.etc."zfs/zed.d/statechange-led.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/statechange-led.sh";
> +      environment.etc."zfs/zed.d/statechange-notify.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/statechange-notify.sh";
> +      environment.etc."zfs/zed.d/vdev_attach-led.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/vdev_attach-led.sh";
> +      environment.etc."zfs/zed.d/vdev_clear-led.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/vdev_clear-led.sh";
> +      environment.etc."zfs/zed.d/zed-functions.sh".source = "${packages.zfsUser}/etc/zfs/zed.d/zed-functions.sh";

why would this abstraction be better except making it more difficult to comprehend/read?
