From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How are you supposed to use fetchpatch?
Date: Sun, 03 Jun 2018 04:05:37 +0000
Message-ID: <41401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41401
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It seems unclear exactly how you are supposed to use `fetchpatch`. I can't find anything by searching.

Specifically, how are you supposed to determine the `sha256` value in advance, as you use `nix-prefetch-url` to determine it for `fetchurl`?

Also, what really is purpose, above `fetchurl`? Git's commit hashes never change, so, any URL pointing to a GitHub commit will be immutable. Or at least, as immutable as any URL you might point something to. Right?

Finally, if you provide the wrong hash to `fetchpatch` inside a package derivation, that package fails to install with an error message – but only the first time you try it. The second time it will silently work.

Is all this documented somewhere? The [contributor guide](https://nixos.org/nixpkgs/manual/#sec-patches) mentions `fetchpatch` but doesn't answer these questions I think.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41401
