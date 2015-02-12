From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Linker flags for sbcl on Darwin
Date: Thu, 12 Feb 2015 20:55:56 +0000
Message-ID: <6321.c74150944@nixpkgs.nixlore.dev>
In-Reply-To: <6321@nixpkgs.nixlore.dev>
References: <6321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6321#issuecomment-74150944
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joelteon This had no effect on my system, the bug is the same.  When I try to build `sbcl` I get:

```
cc -g -Wall -O2 -fdollars-in-identifiers -mmacosx-version-min=10.4 -arch x86_64 -fno-omit-frame-pointer -pagezero_size 0x100000 -I../src/runtime   determine-endianness.c  -lSystem -lc -ldl -o determine-endianness
ld: -rpath can only be used when targeting Mac OS X 10.5 or later
```
