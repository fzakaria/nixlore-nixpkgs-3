From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: dont inconditionnally include glibc
Date: Mon, 13 Aug 2018 03:54:50 +0000
Message-ID: <44538.c412402401@nixpkgs.nixlore.dev>
In-Reply-To: <44538@nixpkgs.nixlore.dev>
References: <44538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44538#issuecomment-412402401
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than grepping for implementation details, I'd just test behaviour instead.

I.e. with `-nostdlib` compiling a file with `#include <stdio.h>` should fail. With `-nostdlib` you should be able to compile and link a program which declares `void _start() { ... }` without getting a `multiple definition of '_start'`error. And so on.

This can go under `pkgs/test/no-standard-files/` or something like that.
