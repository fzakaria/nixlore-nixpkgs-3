From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: implement the (re)mount logic in rust in nixos-init and improve mutable state behaviour
Date: Wed, 16 Dec 2026 11:21:56 +0000
Message-ID: <533343.rc4944989040@nixpkgs.nixlore.dev>
In-Reply-To: <533343.patch.b18381914b13@nixpkgs.nixlore.dev>
References: <533343@nixpkgs.nixlore.dev> <533343.patch.b18381914b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343#discussion_r4944989040
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -258,117 +258,13 @@ in
> [...]
> -            findmnt --type erofs --list --kernel --output TARGET | while read -r mountPoint; do
> -              if [[ ("$mountPoint" =~ ^/run/nixos-etc-metadata\..{10}$ || "$mountPoint" =~ ^/run/nixos-etc-metadata$ ) &&
> -                    "$mountPoint" != "$tmpMetadataMount" ]]; then
> -                umount --lazy "$mountPoint"
> -                rmdir "$mountPoint"
> -              fi
> -            done
> +          if [[ ! $IN_NIXOS_SYSTEMD_STAGE1 ]]; then

Shouldn't you check that the /etc has changed? Otherwise you will run this on every activation.
