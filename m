From: "benpye" <benpye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_mount and systemd-user - (pam_mount.c:477): warning: could not obtain password interactively
Date: Mon, 26 Jul 2021 22:01:34 +0000
Message-ID: <50447.c887056025@nixpkgs.nixlore.dev>
In-Reply-To: <50447@nixpkgs.nixlore.dev>
References: <50447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50447#issuecomment-887056025
X-GitHub-Login: benpye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue, and it is broader than just `pam_mount` unfortunately. I was playing with `pam_zfs_key` which even after this workaround doesn't successfully unmount (see: https://github.com/benpye/nixpkgs/commit/60a0554bc448fee11ced3c2a5b4e8d307f46a5f3). Ultimately the issue is that `pam_systemd` drops root, and then these workarounds all try and avoid issues by skipping the `systemd-user` session. This also doesn't really work because it means we unmount too early.

This is also tracked on the systemd side as https://github.com/systemd/systemd/issues/8598 and I opened an issue on the ZFS repo too https://github.com/openzfs/zfs/issues/12430
