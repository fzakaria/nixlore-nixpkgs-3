From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel security: set nx bit on module ro segments.
Date: Tue, 04 Nov 2014 10:13:09 +0000
Message-ID: <4757.c61618501@nixpkgs.nixlore.dev>
In-Reply-To: <4757@nixpkgs.nixlore.dev>
References: <4757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4757#issuecomment-61618501
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra this is related to this list of hardening features that Ubuntu has that I compared to NixOS last week:  https://nixos.org/wiki/Hardened_NixOS#Overview_of_features

There is quite a lot missing.  I wonder, also given the push-back against turning off profile guided optimizations in order to not compromise on performance, whether there should be a system level toggle for those that want to prioritize security/hardening as well as determinism above full flexibility.

The following are all features missing in NixOS, and in some way they will all interfere with optimal performance and flexibility:
- Stack Protector
- Heap Protector
- Pointer Obfuscation
- Stack ASLR
- Libs/mmap ASLR
- Exec ASLR
- brk ASLR
- VDSO ASLR
- Build as PIE
- Build with Fortify Source
- Build with RELRO
- Build with BIND_NOW
- Non-Executable Memory

For determinism:
- PGO
