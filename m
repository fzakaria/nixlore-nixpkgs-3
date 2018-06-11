From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-modules/lib: doJailbreak mangles `license-files` field
Date: Mon, 11 Jun 2018 18:23:02 +0000
Message-ID: <41857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41857
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I had to override the haskell package `argon2` with `doJailbreak` a while ago to get it installed, recently updating my `ghcWithHoogle` failed because the `license-files:` field in the [original](http://hackage.haskell.org/package/argon2-1.3.0.1/argon2.cabal) was replaced by a `license-file:` field with both lines merged into one as you can see [here](http://ix.io/1cPI).

### Steps to reproduce

Install argon2 with a `doJailbreak` override.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41857
