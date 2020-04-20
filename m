From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: add bool type to enable options, or make use of mkEnableOption
Date: Mon, 20 Apr 2020 18:11:53 +0000
Message-ID: <85628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85628
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When trying out the [nixos-manager graphical user interface for nixos](https://github.com/pmiddend/nixos-manager), I noticed that lots of services had enable options without type information, leading to nixos-manager not showing a slider for them.
Fix this by adding missing type information to manually specified enable options or replacing them by mkEnableOption where appropriate (i.e. trivial text with service name and such).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85628
base-commit: 974920ccd47fc4c1cc4a702b2d36f61d9392d53b
