From: "epipping" <epipping@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libkrb5 fails to compile on Debian
Date: Sun, 12 Jun 2016 04:28:59 +0000
Message-ID: <16161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16161
X-GitHub-Login: epipping
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

libkrb5 (which is a rather central package in the dependency tree, unfortunately) fails to compile on Debian. That's because the system installation of tcl is (but cannot) be used:

```
checking for tclConfig.sh... /usr/lib/tclConfig.sh
checking Tcl info in /usr/lib/tclConfig.sh... /usr/lib/tclConfig.sh: line 2: dpkg-architecture: command not found
/usr/lib//tcl8.6/tclConfig.sh: line 2: dpkg-architecture: command not found
/usr/lib//tcl8.6/tclConfig.sh: line 2: dpkg-architecture: command not found
/usr/lib//tcl8.6/tclConfig.sh: line 2: dpkg-architecture: command not found
/usr/lib//tcl8.6/tclConfig.sh: line 2: dpkg-architecture: command not found
/usr/lib//tcl8.6/tclConfig.sh: line 2: dpkg-architecture: command not found
[...]
/usr/lib//tcl8.6/tclConfig.sh: line 2: dpkg-architecture: command not found
/usr/lib//tcl8.6/tclConfig.sh: line 2: dpkg-architecture: command not found
/home/mi/pipping/nix/store/7z8gn6rf191by47ikdm7m9lp42s55fgn-stdenv/setup: line 644: 17604 Segmentation fault      $configureScript $configureFlags "${configureFlagsArray[@]}"
builder for ‘/home/mi/pipping/nix/store/kr9q6xj3aw41r8s5hyiab89a86mznn3c-libkrb5-1.14.2.drv’ failed with exit code 139
```

(this repeats hundreds of times)
### Steps to reproduce

E.g.  `nix-env -i R` or `nix-env -i maxima` or `nix-env -i julia`
## Technical details
- System: /etc/debian_version: 8.5
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: (this command fails to run for me)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16161
