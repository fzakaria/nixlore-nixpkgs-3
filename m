From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: support custom ld
Date: Mon, 08 Jan 2018 13:30:25 +0000
Message-ID: <33580.c355966510@nixpkgs.nixlore.dev>
In-Reply-To: <33580@nixpkgs.nixlore.dev>
References: <33580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33580#issuecomment-355966510
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, perhaps this isn't the best way to do this:

* `bintools` seems a more natural place to select the linker, and implementing this there leaves open future options such as `lld`.

* `config` seems wrong place for this?  This describes how things are built less than the contents of what is built (`config` seems mostly for expressing things like overrides, enabling/disabling optional features, selecting between implementations like openssl vs libressl).  Selecting linker is more akin to selecting compiler (gcc/clang/...) which is already partially done by selecting platform as part of `localSystem`/`crossSystem` (for Darwin).  Also `config` is an annoying place for settings one might want to control as part of a Hydra job :).

-----
Future settings that are a bit distinct from linker/CC:
* libgcc vs compiler-rt
* libstdc++ vs libc++
* glibc vs musl vs uclibc

(`libc` selection is already somewhat supported as part of `localSystem`/`crossSystem`)
