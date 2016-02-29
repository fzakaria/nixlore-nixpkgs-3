From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_stdenv_preHook:_only_define_$NIX=5FENFORCE=5FPURITY?= =?utf-8?q?_if_it_hasn't_yet_been=E2=80=A6?=
Date: Mon, 29 Feb 2016 11:20:18 +0000
Message-ID: <13570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13570
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: **mass rebuild** - I'm not sure how such changes usually work, does it get merged into staging in order to coincide with other mass rebuilds?

This came out of #13532 - the obvious mechanism for opting out of `NIX_ENFORCE_PURITY` is to define `NIX_ENFORCE_PURITY = false;` in your derivation, but that doesn't work because it's _always_ set to `1` in the `stdenv` preHook. To override it, you have to override the entire preHook, which also implicitly drops whatever else was in the `preHook` (I hope it wasn't important!).

Unfortunately, I wasn't able to test my changes - I started a build and it got somewhere, but since this is a mass rebuild type change, I had to give up before I saw the built results. I think it should work fine, but would appreciate someone more familiar with the stdenv (particularly the ordering of events between the preHook and other environment variables being set) to conform.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13570
base-commit: c23874deda69a9c53d329f1b15a965bef3c0eae5
