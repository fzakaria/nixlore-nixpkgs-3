From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mounting_NFS_=E2=80=93_unit_rpcstatd.service_not_found?=
Date: Sat, 15 Oct 2022 06:25:27 +0000
Message-ID: <76671.c1279674245@nixpkgs.nixlore.dev>
In-Reply-To: <76671@nixpkgs.nixlore.dev>
References: <76671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76671#issuecomment-1279674245
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm this is still an issue.

I migrated one of my servers by deploying the same set of NixOps code to another machine and ran into this issue. And before the migration, everything works fine on every deployment attempt.

What I find related is that when I deploy the first server, I was writing the classic `fileSystems` statement with `fsType` set to `nfs`, and let systemd generators generate the mount unit out of fstab.

Later, I rewrote the code and declare my NFS mounts directly with `systemd.mounts`, along with `pkgs.nfs-utils` installed and  `services.rpcbind.enable` set to true, nothing went wrong during this progress.

And the issue begin to appears when I try to deploy the **same** set of code onto a fresh NixOS install. So I tried to rollback my NixOps code, deploy with `fileSystems` statement once, and then switch to a systemd mount unit, and the problem just disappears.

Strange thing is that even if I remove the mount unit and the `services.rpcbind.enable = true;` statement and do a garbage collect, making sure all profiles with NFS mounts and rpcbind enabled are removed, and then add the mount unit back, everything still works.

I'm running NixOS 22.05, and updated flake inputs before this happens.
`nixpkgs: github:NixOS/nixpkgs/e06bd4b64bbfda91d74f13cb5eca89485d47528f`
