From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx: Check config syntax validity with `nginx -t` in preStart
Date: Thu, 06 Apr 2017 02:39:10 +0000
Message-ID: <24664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24664
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently nginx in NixOS doesn't use the standard practice of checking its config file in systemd's `ExecPreStart` (this is what `ExecPreStart` was made for).

This results in nixops deployments to succeed even with wrong config file syntax.

By checking the config file syntax in `preStart` using `nginx -t`, a nixops will fail correctly on wrong config file syntax.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24664
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
