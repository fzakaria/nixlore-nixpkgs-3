From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Fri, 08 Nov 2019 22:54:06 +0000
Message-ID: <72401.c552022043@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-552022043
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, and @arianvp, that cmdline is wrong. `findiso=` would point to a path relative to the inside of the boot disk partition, so something like `isos/nixos-….iso`, whereas `root=` is a block device of the real systems root.
The bash script inside stage 1 looks for `isos/nixos-….iso` file inside all partitions, and symlinks it to `/dev/root`, which is the default for `root=`.
