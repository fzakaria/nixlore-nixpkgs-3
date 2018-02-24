From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: Calibre with plugins
Date: Sat, 24 Feb 2018 09:51:52 +0000
Message-ID: <35457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35457
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calibre supports plugins, and it is designed to be modified with a large collection of plugins. Currently, I can install plugins normally with `calibre-customize -a someplugin.zip` and it installs it under my home directory. However, I would like to manage the installation and updating of these plugins with nix.

I'm not entirely sure how to achieve this, if even possible. Perhaps, Calibre derivation could have an option `plugins` which is a list of nix packages that are Calibre plugins. Those zip files would then be added under `lib/calibre/calibre/plugins/` in Calibre nix store (not sure though if the plugins work if added there, or is it builtin plugins only). Or `calibreWithPlugins` which would combine `calibre` package and the plugins and wraps them as a one Calibre package.

I'll just put here a few plugins I'm interested in:
- https://github.com/aroig/metadata-sources
- https://github.com/aroig/metadata-readers
- https://www.mobileread.com/forums/showpost.php?p=3339191&postcount=1

I could work on this but it's a bit unclear to me what would be the best way to implement this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35457
