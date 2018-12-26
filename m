From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Switch default linux package to the new LTS, 4.19
Date: Wed, 26 Dec 2018 14:59:00 +0000
Message-ID: <52863.c449977793@nixpkgs.nixlore.dev>
In-Reply-To: <52863@nixpkgs.nixlore.dev>
References: <52863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52863#issuecomment-449977793
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL; DR: I believe the kernel headers should be kept rather fresh, i.e. 4.19 or 4.20 ATM.

IMO reasonable SW does _not_ count on run-time kernel providing all the features that are visible in the headers during build time.  (Except for kernel modules, but those surely don't use the common `linuxHeaders`.)  It should still watch for `ENOSYS` and have fallback code &ndash; at least that's how _I_ write C.  Otherwise you couldn't use binary packages independently or the kernel you choose.

BTW, I've been using 4.19 for months, but I don't really utilize anything special around the kernel.
