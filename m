From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel.nix: boot.vesa implies nomodeset
Date: Thu, 13 Jun 2019 15:59:58 +0000
Message-ID: <63090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63090
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without nomodeset the console is reset to 80x25 after Grub.

###### Motivation for this change

The standard configuration, even with `boot.vesa = true`, results in a tiny virtual console.

###### Things done

Tested this configuration on a VM; did not test this actual change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63090
base-commit: b6e10d79e96487b412ae8a8db5d1bff1b2b58646
