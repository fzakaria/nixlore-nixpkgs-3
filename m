From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdrangel broken
Date: Sun, 10 May 2020 20:26:17 +0000
Message-ID: <87511.c626384646@nixpkgs.nixlore.dev>
In-Reply-To: <87511@nixpkgs.nixlore.dev>
References: <87511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87511#issuecomment-626384646
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the instruction in question is `vextracti128` - part of AVX2 set, which is not present on my and reporter's processor.
```
0x7ffff780b57e <_ZNSt8__detail8_ScannerIcEC2EPKcS3_NSt15regex_constants18syntax_option_typeESt6locale+62>       vextracti128 $0x1,%ymm1,0x58(%rdi)
```
