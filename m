From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: including syslimits.h fails if glibc is in build inputs
Date: Fri, 24 Jul 2015 12:39:31 +0000
Message-ID: <8962.c124507122@nixpkgs.nixlore.dev>
In-Reply-To: <8962@nixpkgs.nixlore.dev>
References: <8962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8962#issuecomment-124507122
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, filtering out that glibc include path fixes the build, so I pushed that for now.

It seems some interaction with usage of `#include_next`, but I don't see the particular cause nor why it doesn't appear everywhere else. Perhaps having `libiconv = glibc;` on linux isn't a good thing.
