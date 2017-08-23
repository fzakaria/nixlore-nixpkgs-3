From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wine not executing most binaries
Date: Wed, 23 Aug 2017 13:17:39 +0000
Message-ID: <28504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28504
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrading my system recently, Wine has stopped working correctly. I do not remember when I last upgraded this system before that, even though it could be helpful in pinpointing the problem. I'm running wineWow/unstable release (I've also tried staging).

I see this error message when running either of my Wine-installed apps (Blizzard Battle.net or Steam):
```
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  154 (GLX)
  Minor opcode of failed request:  3 (X_GLXCreateContext)
  Value in failed request:  0x0
  Serial number of failed request:  168
  Current serial number in output stream:  172
```
I'm using nvidia driver and have `opengl.driSupport32Bit` enabled. Googling this error message suggests to me that Wine no longer has access to the 32-bit driver.

Strange thing is that the launchers don't immediately crash. Battle.net shows a loading bar, and Steam asks me to log in before giving up.

### Steps to reproduce

1. Have wineWow with staging or testing release.
2. Have Battle.net or Steam installed via Wine
3. Run either Battle.net or Steam via Wine

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

@abbradar @bendlas @avnik @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28504
