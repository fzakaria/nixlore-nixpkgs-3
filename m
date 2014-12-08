From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ati_unfree doesn't support xorg-server 1.16
Date: Mon, 08 Dec 2014 18:20:28 +0000
Message-ID: <5266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5266
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ati_unfree` doesn't work since xorg-server 1.16 update. The incompatibility between fglrx 14.4 (and 14.9 as well) and xorg-server 1.16 is already known in arch linux: https://aur.archlinux.org/packages/catalyst/

I see two possible solutions:
1) Downgrade xorg-server to previous version until fglrx is ready for a newer one
2) Upgrade to fglrx beta, which should work: https://aur.archlinux.org/packages/catalyst-test/

Anyway, I think we should find a good solution for future xorg-server updates. It's likely that an xserver update breaks fglrx. It is possible to stick with a specific/older xorg-server version if ati_unfree is enabled? (just like a specific linux kernel if grsecurity is enabled)

see also: #5260, #4923

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5266
