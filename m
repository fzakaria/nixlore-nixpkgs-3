From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.{or,and} -> lib.{bor,band}
Date: Wed, 03 May 2017 07:44:05 +0000
Message-ID: <25475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25475
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `or` requires a special and hacky case on nix parser (because `or`
is also a keyword), which isn't worth the pain, given that this function
is hardly used in all of nixpkgs.

I can't certify that I replaced every occurence of the `or` and `and` functions
because I couldn't find any better way of tracking them than grep, which in
this case is pretty useless.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25475
base-commit: 52b1995250c5dd7443c69818d469ef7db0299ffd
