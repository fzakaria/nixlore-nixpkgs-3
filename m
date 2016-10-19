From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild boot fails when xorg-server build script tries to open directories under /var/tmp
Date: Wed, 19 Oct 2016 05:07:08 +0000
Message-ID: <19673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19673
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-rebuild boot` fails to run due to this:
1. `systemd` will create directories under `/var/tmp` which no user has access to for services with `PrivateTmp=true` set.
2. https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/x11/xorg/overrides.nix#L462 replaces the "compiled" directory for the xorg-server package with a link to `/var/tmp`.
3. the build script will try to descend into sub directories and fail due to 1.

This is the error:

```
cannot open `/nix/store/gv307dkp3r5hzj6jmqq2nxlsj2l31i90-xorg-server-1.18.3/share/X11/xkb/compiled/systemd-private-fc254f6d36da46a69c448c429d105be3-firefox@default.service-CgnwMR':
Permission denied at /nix/store/9g4wc31j7a2xp22xpgwr0qssfxahxdzl-builder.pl line 58.
```

If x/xkb needs to dynamically compile keymaps (I'm guessing that is what that `$out/share/X11/xkb/compiled` directory is for), shouldn't we instead give it its own directory under
`/var/lib/xkb` or similar instead?

Cc: @groxxda
## Technical details
- NixOS: 17.03.git.014efa9M (Gorilla)
- Nix: nix-env (Nix) 1.11.4
- nixpkgs: 17.03.git.e09f343M

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19673
