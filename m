From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Sun, 05 Dec 2021 04:17:57 +0000
Message-ID: <73404.c986163844@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-986163844
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I found it, it's set by `nixos-install` itself [here](https://github.com/NixOS/nixpkgs/blob/46ec9351bbda7758d7c75392a5c7cdf812ebd3a7/nixos/modules/installer/tools/nixos-install.sh#L138). The temporary directory it creates does get created, but somehow ceases to exist prior to the grub installation running. Hmm... Ah, of course, the grub installation is run *within* a `nixos-enter` chroot environment, so the temporary directory path is no longer valid (because there is no `/mnt/tmp.kYftcsVwDN` within the chroot, only outside of it).

EDIT: I feel like this is arguably a bug in `nixos-enter`. Should it really be retaining external environment variables...?
