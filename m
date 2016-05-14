From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Linux API headers to those of the default NixOS kernel
Date: Sat, 14 May 2016 11:49:19 +0000
Message-ID: <15449.c219216081@nixpkgs.nixlore.dev>
In-Reply-To: <15449@nixpkgs.nixlore.dev>
References: <15449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15449#issuecomment-219216081
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO the risk is rather low, but I don't know much about these things. /cc @edolstra anyway.

I presume that programs (e.g. glibc) had some older implementations against older kernels, but when new kernel features get in, they create better implementation of some parts utilizing the new ABI. Then they probably decide during runtime which to use, but they might purge some of the implementations during configure/build-time.
