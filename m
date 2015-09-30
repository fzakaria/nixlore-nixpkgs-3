From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: claws-mail: installing collides with shared_mime_info
Date: Wed, 30 Sep 2015 16:23:18 +0000
Message-ID: <10156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10156
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env -iA clawsMail
...
$ nix-env -f /n -iA shared_mime_info
installing ‘shared-mime-info-1.3’
building path(s) ‘/nix/store/3b9lwyw0wij5x2lf2b973cd8gky2s7ac-user-environment’
Wide character in die at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
collision between ‘/nix/store/xf1ak2dgcjncwpv064qsm21xdw1qyklj-claws-mail-3.11.1/share/mime/aliases’ and ‘/nix/store/f0qq8gi9np98p679qshzwqs4dbyi07aj-shared-mime-info-1.3/share/mime/aliases’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/26kxx0yc56i22cbnnd56yf95kwmwfizm-user-environment.drv’ failed with exit code 255
error: build of ‘/nix/store/26kxx0yc56i22cbnnd56yf95kwmwfizm-user-environment.drv’ failed
```

Thanks @nckx for pointing this out.  In 268b4d5 I added this:

```
ln -sT ${shared_mime_info}/share/mime $out/share/mime
```

so that Claws could find `DATAROOTDIR "/mime/globs"` (DATAROOTDIR being `"/nix/store/...-claws-mail-3.11.1/share"`) from C, but I didn't realize it would cause a collision.  The best fix seems to be to use makeWrapper to give `XDG_DATA_DIRS=${shared_mime_info}/share` to Claws similar to @nckx's 40503a2e, except that Claws includes its own MIME parser that doesn't search XDG_DATA_DIRS, so I'll have to punch this path through harder.

(It would be nice if the conflict resolution algorithm detected when one path is a symlink to the other though.)

[self-assign]

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10156
