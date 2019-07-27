From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: add 3.80
Date: Sat, 27 Jul 2019 21:00:31 +0000
Message-ID: <65469.c515713305@nixpkgs.nixlore.dev>
In-Reply-To: <65469@nixpkgs.nixlore.dev>
References: <65469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65469#issuecomment-515713305
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @symphorien I will try this out with my printer to see if it works all the way. I had the build step of the lgmon but missed the stuff with the static library so didn't come as far as you did.

Regarding using fetchpatch, some of them were from elsewhere, but most of them I had to modify in some way to make them apply.

Patches not applying:
- cnijfilter-3.20-4-libpng15.patch/cnijfilter-3.40-4-libpng15.patch - line missmatches
- cnijfilter-3.20-4-ppd.patch/cnijfilter-4.00-4-ppd.patch - missing `a/` prefix to file names
- cnijfilter-3.80-5-abi_x86_32.patch - missing `a/` and `b/` prefix to file names

Patches applying:
- cnijfilter-3.80-1-cups-1.6.patch
- cnijfilter-3.80-6-cups-1.6.patch
- cnijfilter-3.80-6-headers.patch

I could use the fetchpatch for those three, but the other ones I think requires a local copy with adjustments.
