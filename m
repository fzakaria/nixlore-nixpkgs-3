From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nautilus-sendto 3.8.6 fails to build on NixOS
Date: Fri, 05 Jan 2018 11:11:15 +0000
Message-ID: <33458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33458
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Trying to switch to current trunk a1a3aea fails at nautilus-sendto.

```
...
meson: enabled parallel building
building
build flags: -j1 -l1
[1/3] Compiling C object 'src/nautilus-sendto@exe/nautilus-sendto.c.o'.
[2/3] Linking target src/nautilus-sendto.
[3/3] Generating nautilus-sendto.metainfo.xml_merge with a custom command.
FAILED: src/nautilus-sendto.metainfo.xml 
/nix/store/4wqa1whb42khic67rv9jgip30nxmaii8-python3-3.6.4/bin/python3.6m /nix/store/b9f2218hq9h5vg9k1589xvqzhdmh6gxq-meson-0.44.0/bin/meson --internal msgfmthelper ../src/nautilus-sendto.metainfo.xml.in src/nautilus-sendto.metainfo.xml xml /tmp/nix-build-nautilus-sendto-3.8.6.drv-0/nautilus-sendto-3.8.6/po
msgfmt: cannot locate ITS rules for ../src/nautilus-sendto.metainfo.xml.in
Warning: You are using 'ANSI_X3.4-1968' which is not a Unicode-compatible locale.
You might see errors if you use UTF-8 strings as filenames, as strings, or as file contents.
Please switch to a UTF-8 locale for your platform.
ninja: build stopped: subcommand failed.
```
Maybe upstream bug? Doesn't seem to be nix-specific

### Steps to reproduce
Either nixos-rebuild to aforementioned trunk or nix-build/nix-env nautilus-sendto on the same revision.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33458
