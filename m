From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [RFC] ppc64le enablement
Date: Mon, 20 Aug 2018 18:37:37 +0000
Message-ID: <45340.c414419373@nixpkgs.nixlore.dev>
In-Reply-To: <45340@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340#issuecomment-414419373
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I blindly copied the `--enable-softfloat` flag from the earlier PR. I assumed it was necessary because I had seen linker errors referencing 128-bit float emulation routines when dabbling in cross-building glibc. Thanks for making me challenge that hypothesis :D

I was thinking that maybe passing the `--with-long-double-128` flag to all versions of GCC may cause failures in older versions. But since versions pre-7 didn't support little-endian ppc64 (IIRC), I guess it wouldn't matter either way …
