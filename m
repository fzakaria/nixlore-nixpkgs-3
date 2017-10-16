From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nginx module should allow config passed in as path
Date: Mon, 16 Oct 2017 14:37:12 +0000
Message-ID: <30475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30475
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, it's much more pleasant to go from a string to a path than the other way around, since `builtins.readFile` then forces import-from-derivation and other unpleasantness. The nginx module today unfortunately expects `config` and `appendConfig` to be strings, which means that if my config file comes from a derivation (e.g., `pkgs.substituteAll`) tha forces me to build during evaluation. It doesn't seem terribly hard to support the other use case by deferring the `writeText` a bit more.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30475
