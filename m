From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] check-meta.nix: implement `config.permittedUnfreePackages`
Date: Sun, 05 Aug 2018 19:41:02 +0000
Message-ID: <44518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44518
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to have `allowUnfree = true` set and risk accidentally adding something I didn't intend just because I need a single unfree package. On master you can whitelist a single vulnerable package, but you can only whitelist unfree ones together in a single swoop, this fixes it and generalizes docstring generation somewhat.

I think broken and unsupported packages should be done the same way, but that's not my itch ATM.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44518
base-commit: 6b573157644352f712b4f5484cff286d9803efb9
