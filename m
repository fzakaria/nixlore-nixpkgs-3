From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openRA: Crash on start
Date: Sat, 14 May 2016 13:07:33 +0000
Message-ID: <15456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15456
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Note**: I'm not sure whether the following is an upstream bug or related to packaging.
## Issue description

OpenRA crashes on startup
### Steps to reproduce

`nix-shell -p openra --run openra`

yields:
```
Platform is Linux
Using SDL 2 with OpenGL renderer
Desktop resolution: 1366x768
No custom resolution provided, using desktop resolution
Using resolution: 1366x768
OpenGL version: 3.0 Mesa 11.1.3
Using OpenAL sound engine
Using default device
ALSA lib pcm_dmix.c:1029:(snd_pcm_dmix_open) unable to open slave
AL lib: (EE) ALCplaybackAlsa_open: Could not open playback device 'default': Device or resource busy
Failed to open device. Falling back to default
ALSA lib pcm_dmix.c:1029:(snd_pcm_dmix_open) unable to open slave
AL lib: (EE) ALCplaybackAlsa_open: Could not open playback device 'default': Device or resource busy
Exception of type `System.InvalidOperationException`: Can't create OpenAL device
  at OpenRA.Platforms.Default.OpenAlSoundEngine..ctor () [0x00000] in <filename unknown>:0 
  at OpenRA.Platforms.Default.DeviceFactory.CreateSound () [0x00000] in <filename unknown>:0 
  at OpenRA.Sound.CreateDevice (System.Reflection.Assembly platformDll) [0x00000] in <filename unknown>:0 
  at OpenRA.Sound..ctor (System.String engineName) [0x00000] in <filename unknown>:0 
  at OpenRA.Game.Initialize (OpenRA.Arguments args) [0x00000] in <filename unknown>:0 
  at OpenRA.Program.Run (System.String[] args) [0x00000] in <filename unknown>:0 
  at OpenRA.Program.Main (System.String[] args) [0x00000] in <filename unknown>:0 
which: no zenity in (/nix/store/85294yj3rh72l8yzdkghlxbi8j9yr27i-mono-4.0.4.1/bin:/nix/store/xivdcbxihwx4rgyk09bmsf5r9k4sfyn6-openra-20160508/bin:/nix/store/yvjv42h6aq4a4nbq5bv68zsb5kpps9gw-patchelf-0.9/bin:/nix/store/gc98i9avk6kq6y97a32cwq87i8dl5pkv-paxctl-0.9/bin:/nix/store/ix03iknfgyrx7421fppjdczd9r4sw7pz-gcc-wrapper-5.3.0/bin:/nix/store/l8y2srrkp5fflwph7vq0gllj1k1ai17w-gcc-5.3.0/bin:/nix/store/s0kpgl8a101lkymj599f5a04s4wflf5s-binutils-2.26-dev/bin:/nix/store/h8kggr0qh8rx620vjj5h1j9fj1zivq33-glibc-2.23-bin/bin:/nix/store/7b38vz4w4rjwwww3k53h4s4ysf1ff4gx-coreutils-8.25/bin:/nix/store/7b38vz4w4rjwwww3k53h4s4ysf1ff4gx-coreutils-8.25/bin:/nix/store/q6svr9m8jyxn698a7vxwcpxijyg1p0xs-findutils-4.6.0/bin:/nix/store/2vxwyq0pa7lncn01h3f97s2cq6qh11kx-diffutils-3.3/bin:/nix/store/9jj37ws95k26k8cba52a7lfz8p2f4d3l-gnused-4.2.2/bin:/nix/store/sb5x3l645wrmsvxr8k6rsdg0zwg0p8il-gnugrep-2.22/bin:/nix/store/i5b6s8jgfgf74wffr5z7aa2qmkqcqpdy-gawk-4.1.3/bin:/nix/store/acikdr9h8d0jmrjxfyyh6mnh8dznqv8a-gnutar-1.28/bin:/nix/store/8fngdkhqixp4vjypa74vc5h88chyz0ml-gzip-1.7/bin:/nix/store/02sbljn6a2w27vxg6qhkijycj4qb9lzl-bzip2-1.0.6-bin/bin:/nix/store/zm4d5sc6n9q7x47s14s8bs9l92y7krgh-gnumake-4.1/bin:/nix/store/d20f169ryps7ds2qak0r5n1f4hhxr80h-bash-4.3-p42/bin:/nix/store/azljmspp22hq683p7bva9qkqxhpj0d6p-patch-2.7.5/bin:/nix/store/337fr8vx3jjl78rdbxbdx1q45ix4nngs-xz-5.2.2-bin/bin:/home/m/bin:/var/setuid-wrappers:/home/m/.nix-profile/bin:/home/m/.nix-profile/sbin:/home/m/.nix-profile/lib/kde4/libexec:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/nix/var/nix/profiles/default/lib/kde4/libexec:/run/current-system/sw/bin:/run/current-system/sw/sbin:/run/current-system/sw/lib/kde4/libexec:/home/m/archive/bin:/home/m/archive/bin)
OpenRA needs zenity installed to display a graphical error dialog. See ~/.openra. for log files.
/nix/store/xivdcbxihwx4rgyk09bmsf5r9k4sfyn6-openra-20160508/lib/openra/.launch-game.sh-wrapped: line 7: --question: command not found
```
and
``` bash
cat ~/.openra/Logs/exception.log 
Operating System: Linux (Unix 4.5.2.0)
Runtime Version: Mono 4.0.4 (Stable 4.0.4.1/5ab4c0d Tue May 10 21:24:44 UTC 2016) CLR 4.0.30319.17020
Exception of type `System.InvalidOperationException`: Can't create OpenAL device
  at OpenRA.Platforms.Default.OpenAlSoundEngine..ctor () [0x00000] in <filename unknown>:0 
  at OpenRA.Platforms.Default.DeviceFactory.CreateSound () [0x00000] in <filename unknown>:0 
  at OpenRA.Sound.CreateDevice (System.Reflection.Assembly platformDll) [0x00000] in <filename unknown>:0 
  at OpenRA.Sound..ctor (System.String engineName) [0x00000] in <filename unknown>:0 
  at OpenRA.Game.Initialize (OpenRA.Arguments args) [0x00000] in <filename unknown>:0 
  at OpenRA.Program.Run (System.String[] args) [0x00000] in <filename unknown>:0 
  at OpenRA.Program.Main (System.String[] args) [0x00000] in <filename unknown>:0
```
## Technical details
- System: 16.09pre83100.25e3c09 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre83100.25e3c09"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15456
