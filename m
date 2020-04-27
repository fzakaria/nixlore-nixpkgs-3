From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/xserver: clean up the useXFS option
Date: Mon, 27 Apr 2020 08:57:42 +0000
Message-ID: <86111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86111
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The useXFS option has confusing semantics, being somewhere between a boolean option and
a FontPath specification. Introduce fontPath to replace it and mark the old option as removed.

I hope using `mkRemovedOptionModule` is the right thing to do here. I am not that deep into the module system.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86111
base-commit: cf115674b04bc03f7b79eface2c4cea5b229cb75
