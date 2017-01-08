From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FUSE fs types don't work with systemd mount units
Date: Sun, 08 Jan 2017 12:20:17 +0000
Message-ID: <21748.c271147560@nixpkgs.nixlore.dev>
In-Reply-To: <21748@nixpkgs.nixlore.dev>
References: <21748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21748#issuecomment-271147560
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can't just bake the path to sshfs into mount.fuse (as suggested on IRC), because it's not necessarily sshfs that it's mounting -- but it looks like `mount` looks for `mount.fuse.<fs-type>` first:

    stat("/var/setuid-wrappers/mount.fuse.sshfs", 0x7ffda9c3a610) = -1 ENOENT (No such file or directory)
    stat("/var/setuid-wrappers/mount.fuse", 0x7ffda9c3a610) = -1 ENOENT (No such file or directory)
    stat("/var/run/current-system/sw/bin/mount.fuse.sshfs", 0x7ffda9c3a610) = -1 ENOENT (No such file or directory)
    stat("/var/run/current-system/sw/bin/mount.fuse", {st_mode=S_IFREG|0555, st_size=13040, ...}) = 0

So perhaps the answer is to have each FUSE module emit a `mount.fuse.foo` wrapper that `mount` can find, and which calls `mount.fuse` after setting PATH to `${pkgs.foo}/sbin/`?
