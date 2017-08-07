From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Mon, 07 Aug 2017 21:40:50 +0000
Message-ID: <27672.c320788524@nixpkgs.nixlore.dev>
In-Reply-To: <27672@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#issuecomment-320788524
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that LLVM tests sanitize the environment for programs they run during the test. (`llvm/test/tools/llvm-symbolizer/print_context.c` attempts to run
```
// RUN: %host_cc -O0 -g %s -o %t 2>&1
// RUN: %t 2>&1 | llvm-symbolizer -print-source-context-lines=5 -obj=%t | FileCheck %s
```
where `%host_cc` expands to `/nix/store/…-gcc-wrapper-5.4.0/bin/gcc`.)
Restoring support for standalone `gcc` will fix that.
