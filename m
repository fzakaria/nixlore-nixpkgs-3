From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Thu, 11 May 2017 10:09:55 +0000
Message-ID: <25610.rc115952278@nixpkgs.nixlore.dev>
In-Reply-To: <25610.rc115897067@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.rc115897067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r115952278
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
> @@ -0,0 +1,79 @@
> [...]
> +    systemd.user.services.kbfs = {
> +      description = "Keybase File System";
> +      path = [ "/run/wrappers" ];
> +      preStart = ''
> +      ${optionalString cfg.createMountPoint
> +      "test -d ${cfg.mountPoint} || mkdir -p ${cfg.mountPoint}"
> +      }'';
> +      postStop = "fusermount -u ${cfg.mountPoint}";

Works fine for me? I've been using it the past week with no issues.
With the `exec` call in the `kbfsfuse` binary to `fusermount`, and this `postStop` operation, that's why I have `path = [ "/run/wrappers" ];` defined.

Have you actually tested and confirmed this is the case? Because, if so, you'd actually see that any parameters for a systemd service that execute something (`preStart`, `ExecStart`, `postStop`, etc.) are in fact written to a shell script in the nix store, then the resulting systemd unit actually uses a full path to these scripts:
```
[Unit]
Description=Keybase File System

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/mry6hpzxg44idk6pmqhcjvxzr665y43p-glibc-locales-2.25/lib/locale/locale-archive"
Environment="PATH=/run/wrappers/bin:/nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/bin:/nix/store/dqzqrrampaf665laggc4ng33dfbxv5q7-findutils-4.6.0/bin:<*SNIP*>
Environment="TZDIR=/nix/store/ib356ccx25xixzjmj0fmgdv61kj1f398-tzdata-2016j/share/zoneinfo"



ExecStart=/nix/store/sqv84hq2j879z92pg71h2pmjr0kg58cc-kbfs-20170209.d1db463-bin/bin/kbfsfuse -label kbfs /home/cmacrae/keybase
ExecStartPre=/nix/store/n44y06vk1b18knzng7w9dswkr0dnbm38-unit-script/bin/kbfs-pre-start
ExecStopPost=/nix/store/0ag4fi7jgh1x23y3f7mxpvvihhkbqza5-unit-script/bin/kbfs-post-stop
Restart=always
RestartSec=3
```
