From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] weechat: make language plugins optional
Date: Thu, 18 Feb 2016 06:17:59 +0000
Message-ID: <13092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13092
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're still enabled by default, but now can be disabled.

Python has not been made optional due to the additional complexity of:
- python2 vs python3
- pync support on Darwin
  Making Python support optional should be revisited at another time.

I've tested this locally, disabling guile, lua, perl and tcl, but keeping ruby enabled, with Nix on Arch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13092
base-commit: 5ed9176c52e4ceed2755a19b3e8357a0772de8ff
