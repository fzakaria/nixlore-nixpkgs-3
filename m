From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't let Qt require a minimum kernel of 3.17+ (even if we're building against headers satisfying that requirement)
Date: Wed, 16 May 2018 00:49:23 +0000
Message-ID: <40577.c389359578@nixpkgs.nixlore.dev>
In-Reply-To: <40577@nixpkgs.nixlore.dev>
References: <40577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40577#issuecomment-389359578
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah now I get what you mean:
````
$ file result/lib/libQt5Core.so.5.10.1
result/lib/libQt5Core.so.5.10.1: ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.17.0, stripped
                                                                                                                                                                                                               ^^^^^^^^^^^^^^^^^^^^
````

Well that's crazy. I wonder what's causing the kernel version tag to be emitted.
