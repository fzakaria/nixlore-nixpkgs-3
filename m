From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Wed, 05 Feb 2020 17:01:15 +0000
Message-ID: <75827.c582507677@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-582507677
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiling NCCL as part of the Pytorch build also fails -- not sure why yet:
```
make[2]: Entering directory '/build/source/third_party/nccl/nccl/src/collectives/device'
Generating rules                               > /build/source/build/nccl/obj/collectives/device/Makefile.rules
/bin/sh: ./gen_rules.sh: not found
Generating nccl.pc.in                          > /build/source/build/nccl/lib/pkgconfig/nccl.pc
Compiling  functions.cu                        > /build/source/build/nccl/obj/collectives/device/functions.o
nvlink error   : Undefined reference to '_Z25ncclBroadcastRing_copy_i8P14CollectiveArgs' in '/build/source/build/nccl/obj/collectives/device/functions.o' (target: sm_35)
 <...tons of similar nvlink errors...>
```
