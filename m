From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki{,-bin}: 26.09.4 -> 26.11
Date: Sat, 19 Dec 2026 06:29:01 +0000
Message-ID: <604505.c7862374387@nixpkgs.nixlore.dev>
In-Reply-To: <604505@nixpkgs.nixlore.dev>
References: <604505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604505#issuecomment-7862374387
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 1 package failed to build:
>
>     anki-sync-server

Looks like [some tests failed](https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/50439671734/job/155632748887#step:6:18583). If I understood [the raw log](https://github.com/evanwporter/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf/checks/155632748887/logs) correctly, all the errors came from the interactions of some sort of synchronization calls (`sync::` prefix) with [`dynamic_store.rs`](https://docs.rs/system-configuration/latest/src/system_configuration/dynamic_store.rs.html), which has to do with [fetching network configuration](https://developer.apple.com/documentation/systemconfiguration) on macOS.

I am guessing this has something to do with the sandboxing of the build environment. I neither own nor use macOS systems and cannot verify my guesses or vest confidence in them. Even after a great deal of reading, I have no idea how it can be fixed properly or even where to begin.

@evanwporter Do you have any idea? Alternatively, considering that the `anki` package already contains `doCheck = !stdenv.hostPlatform.isDarwin;`, and that this is a security update at its core, would it be okay to set the same thing for `anki-sync-server` (since it inherits from `anki`) and move this change forward?
