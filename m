From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Filter out "null" from nix-buffer packages
Date: Mon, 12 Feb 2018 14:25:11 +0000
Message-ID: <34896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34896
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Null packages cause an error. This adds a filter to prevent "makeSearchPath" from sending an error.

We can't guarantee that every package is going to be nonnull in some cases. See reflex-frp/reflex-platform#240

/cc @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34896
base-commit: 8a60770f6b31211ba3d68b812a285fdf619a544f
