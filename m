From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] quazip: Fix $out variable in installFlags.
Date: Sat, 20 Sep 2014 10:35:47 +0000
Message-ID: <4183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4183
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was producing an empty directory because the nix was not evaluating $out, and qmake evaluates $o.

See the logs/contents from the last hydra evaluation: http://hydra.nixos.org/build/14258828

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4183
base-commit: 71230bafab9c131a80bce3e44158b829631559db
