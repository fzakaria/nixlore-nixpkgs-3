From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teamviewer: init at 11.0.52520, remove older versions
Date: Thu, 03 Dec 2015 15:20:33 +0000
Message-ID: <11431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11431
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This improves our TeamViewer derivation in several ways:
1. Use upstream URL with a fixed package version (yay!).
2. Use `patchelf` instead of `LD_LIBRARY_PATH`.
3. Patch 64-bit dependencies in, too.
4. Run `teamviewerd` in non-graphical mode, too (they support SSH-like remote shell now).
5. Add `.desktop` file.
6. Add more (`dlopen()`ed) dependencies, use system `qt4` and `xdg-utils`.
7. Change configuration path to `/var/lib/teamviewer` to be persistent.
8. Change log path to `/var/log/teamviewer` to exclude version from path.

I haven't tested the server mode much (I'll look at this later, so this is WIP for now), client works good. cc @jagajaga 

P.S.: Old versions are removed mainly because I've not found fixed version URLs for them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11431
base-commit: 211c9ab28b72b56b6e6ec06236bb31f6b4c45273
