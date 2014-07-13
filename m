From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/znc-service: don't use types.string (it's deprecated)
Date: Sun, 13 Jul 2014 18:35:01 +0000
Message-ID: <3262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3262
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from s/types.string/types.str/ (or types.lines where appropriate):
- port is changed from string to int.
- extraFlags is changed from types.string (with unfortunate merge
  semantics) into a list of strings. A list of strings merge better:
  one space is added between elements.

CC @chexxor

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3262
base-commit: a9858101bc535e3bd08c17e5d052c7083217d5ca
