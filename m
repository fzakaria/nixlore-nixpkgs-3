From: "alxempirical" <alxempirical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tightvnc fails to build on OS X
Date: Mon, 18 Apr 2016 22:40:00 +0000
Message-ID: <14809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14809
X-GitHub-Login: alxempirical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing `tightvnc` fails with `ld: library not found for -lXext` when linking `vncconnect`.  I do have `libXext`, might just be a matter of pointing the build system at it:
```
# find / -name libXext\*
find: /dev/fd/3: Not a directory
find: /dev/fd/4: Not a directory
/nix/store/cpjgfhls1sk0pqv2b0n89whazf62hm5r-libXext-1.3.3/lib/libXext.6.dylib
/nix/store/cpjgfhls1sk0pqv2b0n89whazf62hm5r-libXext-1.3.3/lib/libXext.dylib
/nix/store/cpjgfhls1sk0pqv2b0n89whazf62hm5r-libXext-1.3.3/lib/libXext.la
/nix/store/cpjgfhls1sk0pqv2b0n89whazf62hm5r-libXext-1.3.3/share/doc/libXext
/opt/X11/lib/libXext.6.dylib
/opt/X11/lib/libXext.dylib
```
### Steps to reproduce

`nix-env -i tightvnc` [produces this output.](https://github.com/NixOS/nixpkgs/files/224906/tightvnc-fail.txt)  This is after several attempts at that command.  Please let me know how to roll back if it would be helpful.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

OS X 10.11.4 (15E65)
- Nix version: (run `nix-env --version`)
```
alx$ nix-env --version
nix-env (Nix) 1.11.2
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
alx$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09pre80183.551296a"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14809
