From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tes3mp doesn't launch
Date: Sat, 16 May 2020 17:46:33 +0000
Message-ID: <87967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87967
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tes3mp crashes on launch like described in https://github.com/TES3MP/openmw-tes3mp/issues/542

**To Reproduce**
Steps to reproduce the behavior:
1. Create a shell with tes3mp using `nix-shell -p tes3mp-openmw`
2. Launch server browser using `tes3mp-browser`
3. Connect to any server.
4. The game will crash.

**Expected behavior**
A game was expected to launch and run.

**Additional context**
tes3mp crash log:
```
libGL error: failed to load driver: iris
libGL error: MESA-LOADER: failed to open swrast (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: swrast
Got an X11ErrorHandling call display=0x2144000 event=0x7ffdebd0e6c0
GLXBadContext
Major opcode: 150
Minor opcode: 6
Error code: 156
Request serial: 101
Current serial: 100
  ResourceID: 71303171
Got an X11ErrorHandling call display=0x2144000 event=0x7ffdebd0e4f0
BadValue (integer parameter out of range for operation)
Major opcode: 150
Minor opcode: 3
Error code: 2
Request serial: 100
Current serial: 101
  Value: 0
Loading config file: /home/smakarov/.config/openmw/openmw.cfg... done.
Loading config file: /nix/store/9vcp5m8mzh472q7r9q8i3zjc1dy7zn2f-openmw-tes3mp-2019-11-19/etc/openmw/openmw.cfg... done.
TES3MP client 0.7.0-alpha (Linux 64-bit)
Protocol version: 7
Oldest compatible commit hash: 292536439e
------------------------------------------------------------
OpenMW version 0.44.0
Using Cyrillic font encoding.
[2020-05-16 20:34:15] [INFO]: tes3mp started
Loading settings file: /nix/store/9vcp5m8mzh472q7r9q8i3zjc1dy7zn2f-openmw-tes3mp-2019-11-19/etc/openmw/tes3mp-client-default.cfg
[2020-05-16 20:34:15] [WARN]: Received ID_CONNECTION_REQUESTED_ACCEPTED from 149.172.198.154|25570
idx: 0	checksum: 34282D67	file: /home/smakarov/.steam/steam/steamapps/common/Morrowind/Data Files/Morrowind.esm
idx: 1	checksum: 211329EF	file: /home/smakarov/.steam/steam/steamapps/common/Morrowind/Data Files/Tribunal.esm
idx: 2	checksum: 9EB62F26	file: /home/smakarov/.steam/steam/steamapps/common/Morrowind/Data Files/Bloodmoon.esm
OSG version: 3.4.1
Loading settings file: /nix/store/9vcp5m8mzh472q7r9q8i3zjc1dy7zn2f-openmw-tes3mp-2019-11-19/etc/openmw/settings-default.cfg
Loading settings file: /home/smakarov/.config/openmw/settings.cfg
Got an X11ErrorHandling call display=0x2144000 event=0x7ffdebd0e100
GLXBadContext
Major opcode: 150
Minor opcode: 6
Error code: 156
Request serial: 156
Current serial: 155
  ResourceID: 71303177
Got an X11ErrorHandling call display=0x2144000 event=0x7ffdebd0df30
BadValue (integer parameter out of range for operation)
Major opcode: 150
Minor opcode: 3
Error code: 2
Request serial: 155
Current serial: 156
  Value: 0
Error: Unable to create OpenGL graphics context: Could not create GL context: BadValue (integer parameter out of range for operation)
[2020-05-16 20:34:16] [INFO]: tes3mp stopped

ERROR: Failed to create GraphicsContext
```
**Possible workaround**
I tried to run tes3mp with libstdc++ from gcc9 using LD_PRELOAD and the game launched successfully.  Maybe building tes3mp using the same toolchain as for openmw would resolve issue, but I didn't manage to do it.

**Notify maintainers**

@gnidorah

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.09.20200513.8ba41a1 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200501_941f952`
 - channels(root): `"nixos-20.09pre223023.fce7562cf46"`
 - channels(smakarov): `""`
 - nixpkgs: `/etc/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: openmw-tes3mp
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87967
