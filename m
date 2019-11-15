From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Epic Games Launcher returns exit code 53 in Lutris
Date: Fri, 15 Nov 2019 07:08:00 +0000
Message-ID: <73445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73445
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It does not do anything visible, and exits with no useful debugging information.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `lutris`
2. Run "Epic Games Store"

**Expected behavior**
It should run the launcher without crashing.

**Additional context**
I just ran `sudo nixos-rebuild switch --upgrade` successfully, so all the packages are up to date.

Full Lutris log:

```text
$ lutris 
/usr/bin/ldconfig: Can't open cache file /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/etc/ld.so.cache
: No such file or directory
2019-11-15 20:02:41,421: Failed to get libraries from ldconfig: Command '['/usr/bin/ldconfig', '-p']' returned non-zero exit status 1.
2019-11-15 20:02:41,967: Running Lutris 0.5.3
2019-11-15 20:02:41,968: Using NVIDIA drivers 435.21 for x86_64
2019-11-15 20:02:41,968: GPU: GeForce GTX 980 Ti
2019-11-15 20:02:41,968: GPU: 10DE:17C8 1043:855B using nvidia drivers
2019-11-15 20:02:41,968: i386 libGL.so.1 missing (needed by opengl)
2019-11-15 20:02:41,968: x86_64 libGL.so.1 missing (needed by opengl)
2019-11-15 20:02:41,968: i386 libvulkan.so.1 missing (needed by vulkan)
2019-11-15 20:02:41,968: x86_64 libvulkan.so.1 missing (needed by vulkan)
2019-11-15 20:02:41,987: Vulkan is supported
2019-11-15 20:02:41,987: Updating DXVK versions
2019-11-15 20:02:42,121: Connected to lutris.net as l0b0
2019-11-15 20:02:42,514: Updating D9VK versions
2019-11-15 20:02:45,318: Replacing /home/username/Games/epic-games-store/drive_c/windows/system32/dxgi with DXVK version
2019-11-15 20:02:45,318: Replacing /home/username/Games/epic-games-store/drive_c/windows/system32/d3d11 with DXVK version
2019-11-15 20:02:45,319: Replacing /home/username/Games/epic-games-store/drive_c/windows/system32/d3d10core with DXVK version
2019-11-15 20:02:45,319: Replacing /home/username/Games/epic-games-store/drive_c/windows/system32/d3d10_1 with DXVK version
2019-11-15 20:02:45,319: Replacing /home/username/Games/epic-games-store/drive_c/windows/system32/d3d10 with DXVK version
2019-11-15 20:02:45,319: Replacing /home/username/Games/epic-games-store/drive_c/windows/syswow64/dxgi with DXVK version
2019-11-15 20:02:45,319: Replacing /home/username/Games/epic-games-store/drive_c/windows/syswow64/d3d11 with DXVK version
2019-11-15 20:02:45,319: Replacing /home/username/Games/epic-games-store/drive_c/windows/syswow64/d3d10core with DXVK version
2019-11-15 20:02:45,319: Replacing /home/username/Games/epic-games-store/drive_c/windows/syswow64/d3d10_1 with DXVK version
2019-11-15 20:02:45,319: Replacing /home/username/Games/epic-games-store/drive_c/windows/syswow64/d3d10 with DXVK version
Running /home/username/.local/share/lutris/runners/wine/lutris-wf-nofshack-4.15-x86_64/bin/wine /home/username/Games/epic-games-store/drive_c/Program Files (x86)/Epic Games/Launcher/Portal/Binaries/Win32/EpicGamesLauncher.exe -opengl
esync: up and running.
Waiting on children
All children gone
Exit with returncode 53
2019-11-15 20:02:47,393: Game still running (state: running)
2019-11-15 20:02:47,393: Stopping Epic Games Store (wine)
2019-11-15 20:02:48,822: Shutting down Lutris
```

I tried installing all the [Lutris Wine dependencies](https://github.com/lutris/lutris/wiki/Wine-Dependencies#archantergosmanjaroother-arch-derivatives) (except for libldap, which I couldn't find, resulting in [my current configuration](https://gitlab.com/victor-engmark/root/blob/a8f927ce5a7bfea47a85b2d4a2d8d6e48d0488f2/configuration.nix)), but it still fails in the same way.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.83, NixOS, 19.09.1223.cb2cdab7136 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(username): `""`
 - channels(root): `"nixos-19.09.1223.cb2cdab7136, nixos-unstable-20.03pre200231.7827d3f4497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: lutris
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73445
