From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: including syslimits.h fails if glibc is in build inputs
Date: Fri, 24 Jul 2015 12:53:56 +0000
Message-ID: <8962.c124510735@nixpkgs.nixlore.dev>
In-Reply-To: <8962@nixpkgs.nixlore.dev>
References: <8962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8962#issuecomment-124510735
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible problem:
- Without glibc in cflags: include limits.h is found in gcc include-fixed.
- With glibc in cflags, limits.h is first found in glibc and then syslimits.h from gcc breaks.
