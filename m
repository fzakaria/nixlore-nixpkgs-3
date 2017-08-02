From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsWithPackages broken in master
Date: Wed, 02 Aug 2017 14:59:15 +0000
Message-ID: <27873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27873
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `emacsWithPackages` function stopped working in recent versions of `master`. To reproduce, run `emacs` inside of

    nix-shell -p 'emacsWithPackages (p: with p.melpaPackages; [bbdb use-package])'

and try to load `use-package`. The result on my system at be0071c2d7053 is

    Symbol's function definition is void: use-package

..., but in earlier versions of Nixpkgs this used to work fine.

Ping: @mdorman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27873
