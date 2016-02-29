From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv preHook: only define $NIX_ENFORCE_PURITY if it hasn't yet been set
Date: Mon, 29 Feb 2016 21:20:41 +0000
Message-ID: <13583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13583
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: **mass rebuild** - I'm not sure how such changes usually work, does it get merged into staging in order to coincide with other mass rebuilds?

This came out of #13532 - the obvious mechanism for opting out of `NIX_ENFORCE_PURITY` is to define `NIX_ENFORCE_PURITY = false;` in your derivation, but that doesn't work because it's _always_ set to `1` in the `stdenv` preHook. To override it, you have to override the entire preHook, which also implicitly drops whatever else was in the `preHook` (I hope it wasn't important!).

Unfortunately, I wasn't able to test my changes - I started a build and it got somewhere, but since this is a mass rebuild type change, I had to give up before I saw the built results. I think it should work fine, but would appreciate someone more familiar with the stdenv (particularly the ordering of events between the preHook and other environment variables being set) to conform.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13583
base-commit: dd53c65dccb6f3e45262909cd2d4548014214f12
