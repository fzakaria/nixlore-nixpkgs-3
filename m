From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] binutils: 2.46.1 -> 2.47
Date: Sat, 02 Jan 2027 14:30:06 +0000
Message-ID: <598304.rc5122806764@nixpkgs.nixlore.dev>
In-Reply-To: <598304.patch.4339ffd29d5e@nixpkgs.nixlore.dev>
References: <598304@nixpkgs.nixlore.dev> <598304.patch.4339ffd29d5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598304#discussion_r5122806764
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix

this `"s390-unknown-linux-gnu"` line should be dropped. otherwise, `binutils-unwrapped-all-targets` fails when building for s390-unknown-linux-gnu with
```
*** Configuration s390-ibm-linux-gnu is obsolete.
*** Specify --enable-obsolete to build it anyway.
*** Support will be REMOVED in the next major release of BINUTILS,
*** unless a maintainer comes forward.
make: *** [Makefile:3077: configure-bfd] Error 1
make: Leaving directory '/build/build-s390-unknown-linux-gnu'
```
during the configure. we *could* enable the obsolete feature but we suspect noöne cares about 32-bit s390, and it's deprecated so we'd have to yeet it in the future anyway.
