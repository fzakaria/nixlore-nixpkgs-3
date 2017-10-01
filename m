From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Rust] How to package crate without Cargo.lock
Date: Sun, 01 Oct 2017 11:13:25 +0000
Message-ID: <29981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29981
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to (locally) package a crate which does not (yet) have a `Cargo.lock` file. I asked how to do this before [on the Mailinglist](https://groups.google.com/forum/#!topic/nix-devel/vQPfaSBUe1Q) but I got no answer which helped me enough to get it packaged.

An example how I want to package it in my local configuration is in the initial email in this thread. There I try to package `imag` 0.3.0, 0.4.0 was released just a few days ago, so if you want to try yourself when helping me, chose either.

As far as I can tell, the `cargoDepsHook` does not get evaluated from my package definition and the `cargoUpdateHook` runs _after_ the check whether a `Cargo.lock` exists, so I cannot use it.

The documentation on this subject is rather sparse... so I guess if I can get it packaged I may update the documentation on the rust packaging a bit :smile:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29981
