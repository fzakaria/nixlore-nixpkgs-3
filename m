From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure: fclones
Date: Thu, 31 Dec 2026 20:15:44 +0000
Message-ID: <608075.c8264449251@nixpkgs.nixlore.dev>
In-Reply-To: <608075@nixpkgs.nixlore.dev>
References: <608075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608075#issuecomment-8264449251
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm fclones fails to build, with that message, on zfs that came from `zpool create -O mountpoint=none -O atime=off -O compression=zstd -O xattr=sa -O acltype=posixacl -O encryption=aes-256-gcm -O keyformat=passphrase -o autotrim=on`. (I haven't tried to minimize that to see what part is triggering it; this is a real host not a scratch box.)

`xattr=sa` is the default for ZFS.
https://openzfs.github.io/openzfs-docs/man/master/7/zfsprops.7.html#xattr
