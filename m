From: "teburd" <teburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Closure size of musl C++ programs bloated due to location of libstdc++
Date: Tue, 15 Dec 2020 02:44:29 +0000
Message-ID: <75476.c745015575@nixpkgs.nixlore.dev>
In-Reply-To: <75476@nixpkgs.nixlore.dev>
References: <75476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75476#issuecomment-745015575
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the current problem is the wrapper scripts depend on bash, which depends on a glibc built version of bash

Removing the wrappers from the -dev package of course solves the issue... now musl no longer depends on glibc in my local derivation, but the wrappers might be useful to someone, somewhere.

Any other of these chicken/egg type problems solved already in nix?
