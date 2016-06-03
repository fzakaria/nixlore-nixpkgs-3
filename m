From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging firefox extensions
Date: Fri, 03 Jun 2016 14:08:25 +0000
Message-ID: <15959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15959
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to package the [Arc Firefox Theme](https://github.com/horst3180/arc-firefox-theme), which complements the [Arc Theme](https://github.com/horst3180/arc-theme) for desktop environments based on GTK. It is a set of three extensions for Firefox (`*.xpi` files) that should be installed into the Firefox extensions directory (`${firefox-unwrapped}/lib/firefox-xx.x.x/browser/extensions/` I think).

Since the store is read-only, that can not be done directly. Therefore a means of installing Firefox extensions should be created in NixOS.

Would it be feasible to have a directory `/run/current-system/sw/share/firefox/extensions` containing symbolic links to installed extensions (`*.xpi` files), and make `${firefox-unwrapped}/lib/firefox-xx.x.x/browser/extensions` be a symbolic link to it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15959
