From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Cross binutils
Date: Wed, 26 Apr 2017 04:38:49 +0000
Message-ID: <25232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25232
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There's a lot more consistency now:
 - binutils binaries are always prefixed, when compiling from Darwin and Linux alike
 - binutils + cctools are always mixed together the same way if Darwin is the target

And there are tests to insure the darwin-targeting binutils+cctools mashups do build.

The main question is whether we want to so prefix the binutils derivation name, or adopt another convention distinguished from the existing `build != host` suffixes.

Builds on https://github.com/NixOS/nixpkgs/pull/25227, factored out of https://github.com/NixOS/nixpkgs/pull/25047

###### Things done

- http://hydra.nixos.org/eval/1359577

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25232
base-commit: f2e2463367818f287bcb948e9eb7dec416cc57af
