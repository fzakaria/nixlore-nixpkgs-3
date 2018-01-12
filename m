From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix copy in runInLinuxVM is very slow
Date: Fri, 12 Jan 2018 11:56:18 +0000
Message-ID: <33779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33779
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm seeing an extreme performance difference between `nix copy` and a regular `cp -rH`. Example output given below:

Code:
<pre>
path=/nix/store/0i2jd68mp5g6h2sa5k9c85rb80sn8hi9-hello
du -h --max-depth=1 $path;
time cp -rH $path /mnt/tmp/$(basename $path)
time nix copy --no-recursive --to "local?root=/mnt" --no-check-sigs $path
</pre>

Output:
<pre>
44K     /nix/store/0i2jd68mp5g6h2sa5k9c85rb80sn8hi9-hello-2.10/bin
580K    /nix/store/0i2jd68mp5g6h2sa5k9c85rb80sn8hi9-hello-2.10/share
628K    /nix/store/0i2jd68mp5g6h2sa5k9c85rb80sn8hi9-hello-2.10

real    0m0.524s
user    0m0.005s
sys     0m0.017s
warning: the group 'nixbld' specified in 'build-users-group' does not exist
warning: the group 'nixbld' specified in 'build-users-group' does not exist
[1 copied (0.2 MiB)]

real    0m7.033s
user    0m0.189s
sys     0m2.453s
</pre>

Extend this to 2GB worth of /nix/store paths to copy and the operation takes over an hour.

### Steps to reproduce

I'll try to put together a portable reproducer soon that can be run easily.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.75, NixOS, 17.09.2683.360089b3521 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixpkgs-17.09.2683.360089b3521, unstable-18.03pre125026.f607771d0f5, nixos-17.09.2683.360089b3521"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33779
