From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nofail option breaks remounting changed filesystems
Date: Sat, 06 Feb 2021 13:39:32 +0000
Message-ID: <31260.c774479078@nixpkgs.nixlore.dev>
In-Reply-To: <31260@nixpkgs.nixlore.dev>
References: <31260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31260#issuecomment-774479078
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the problem. It is caused by the `mount.vboxsf` command not supporting the `nofail` option. The fstab is converted to systemd.mount units by the systemd-fstab-generator, which then call the specific mount command, leading to the failure. At least some fuse filesystems (tested with apfs-fuse) have a similar problem. I think the best solution would be to convince the developers of these mount commands to implement support for the `nofail` option or at least ignore this option as the man page for the `mount` command says, that the `nofail` option is supported by every filesystem.
