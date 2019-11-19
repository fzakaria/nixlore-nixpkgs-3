From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Tue, 19 Nov 2019 14:37:36 +0000
Message-ID: <73574.c555536255@nixpkgs.nixlore.dev>
In-Reply-To: <73574@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#issuecomment-555536255
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems good, but in general what are these safe plugins and where do they come from? I ask because long term I want to always use separate derivations for libgcc, libstdc++, etc, just as we do for compiler-rt and libc++, etc (#26004).

They are provided by the packages itself. i.e.:
```
$ file $(nix-build --no-out-link '<nixpkgs>' -A stdenv.cc.cc.lib)/lib/libstdc++.so.*-gdb.py
```
Gdb looks for them next to the library and load them if their path is white-listed.
