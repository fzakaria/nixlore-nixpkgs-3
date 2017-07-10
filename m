From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: Store one package per line in nix-support/propagated-*
Date: Mon, 10 Jul 2017 16:06:23 +0000
Message-ID: <27284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27284
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This makes those files a bit easier to read. Also, for what it's worth, it brings us one tiny step closer to handling spaces in store paths.

Also, I optimized handling of many transitive deps with read. Probably, not very beneficial, but nice to enforce the pkg-per-line structure. Doing so let me find much dubious code and fix it.

Two misc notes:

 - `propagated-user-env-packages` also needed to be adjusted as sometimes it is copied to/from the propagated input files.

 - `local fd` should ensure that file descriptors aren't clobbered during recursion.

###### Things done

Built stdenv on Darwin and Linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27284
base-commit: f385e224e5962cc80026171249a230d7111cc9bf
