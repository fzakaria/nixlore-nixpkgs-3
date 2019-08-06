From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix store on nilfs2 does not work out of the box
Date: Tue, 06 Aug 2019 14:34:57 +0000
Message-ID: <65548.c518696745@nixpkgs.nixlore.dev>
In-Reply-To: <65548@nixpkgs.nixlore.dev>
References: <65548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65548#issuecomment-518696745
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>that doesn't seem to survive (is that expected?).

Yes: https://www.freedesktop.org/wiki/Software/systemd/RootStorageDaemons/
So either:
 - start it with an `@` at the beginning of `argv[0]`, e.g. using `( exec -a @nilfs_cleanerd nilfs_cleanerd ) &`
 - if it doesn't need to run in the initramfs, prefer running it from the root filesystem, probably using a systemd service like [btrfs does for scrubbing](https://github.com/NixOS/nixpkgs/blob/b3a88b8d10625e097d6da9cb6a7dca797f9f8f8e/nixos/modules/tasks/filesystems/btrfs.nix#L116-L12).
