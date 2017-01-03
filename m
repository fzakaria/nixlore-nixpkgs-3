From: "fduraffourg" <fduraffourg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Glusterfs does not install mount.glusterfs
Date: Tue, 03 Jan 2017 15:59:09 +0000
Message-ID: <21619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21619
X-GitHub-Login: fduraffourg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The glusterfs derivation does not install mount.glusterfs. So it is not possible to mount glusterfs filesystems.

     ls /nix/store/8p888wid9lm02zw0gaqzdzv41d8yc75r-glusterfs-3.8.1/sbin
     fusermount-glusterfs  gcron.py  gfind_missing_files  glfsheal  gluster  glusterd  glusterfind  glusterfs  glusterfsd  snap_scheduler.py


### Steps to reproduce

Install glusterfs and try to mount a glusterfs. Even if you don't have a cluster ready, mount should return an error:

     mount -t glusterfs 172.16.0.167:/var/gluster/testvol tmp/mnt

Look inside the sbin folder, there is no mount.glusterfs file.

## Solution

The makefile that install mount.glusterfs (`/xlators/mount/fuse/utils/Makefile`) concatenates `DESTDIR` and `mountutildir` to find the right directory. For an unknown reason, the configure flags set mountutildir to `$out/sbin` but when executed by the Makefile it get evaluated to `ut/sbin`. So by removing the configureFlag `--with-mountutildir="$out/sbin"` the file get installed properly.

But then this script is not able to find basic utilities like sed, cat, grep, etc because no PATH is set. We can use makeWrapper to set it. On the postInstall phase I add:

    wrapProgram $out/sbin/mount.glusterfs --set PATH "${pkgs.stdenv.lib.makeBinPath [ pkgs.coreutils pkgs.gnused pkgs.attr pkgs.gnugrep]}"

And I also add makeWrapper to buildInputs.

It still print an error about `getfattr` not found (even so it is in the PATH) but at least I can mount my glusterfs volumes.

Should I do a PR for this or will someone else provide a better fix?

## Technical details

* System: 16.09.1272.81428dd (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1272.81428dd"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21619
