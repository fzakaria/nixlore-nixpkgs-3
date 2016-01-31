From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix chromium's pepper flash
Date: Sun, 31 Jan 2016 09:45:17 +0000
Message-ID: <12713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12713
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit of a fragile fix, but I don't know enough nix to fix it more robustly.

This reorders the `allowedVars` so that `flashVersion` is replaced before `flash` to avoid the buggy behavior.

CC: @vcunat 

Addresses #12710.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12713
base-commit: f7af2272a2ea8f12eecd337aee046345172bebec
