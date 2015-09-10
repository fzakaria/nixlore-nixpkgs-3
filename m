From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos containers: fix system path when reloading
Date: Thu, 10 Sep 2015 10:55:09 +0000
Message-ID: <9772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9772
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @edolstra reload is broken for declarative containers, `/nix/var/nix/profiles/system` just doesn't exist. I've tested this change briefly and seems to work correctly.

This is quite a blocker for declarative containers, currently they can only be restarted.

I'm not sure if this also applies to imperative containers though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9772
base-commit: d89912cbdb0c92a1440fbdc8ca69fdbeb49388be
