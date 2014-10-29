From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libiconv: update to 1.14
Date: Wed, 29 Oct 2014 09:55:08 +0000
Message-ID: <4419.c60897297@nixpkgs.nixlore.dev>
In-Reply-To: <4419@nixpkgs.nixlore.dev>
References: <4419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4419#issuecomment-60897297
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, libiconv 1.14 does not build on Linux. This is an issue. I don’t think I can (look at how to) fix it now. So I won’t mind if this PR is closed without merging.

On the other hand, thanks a lot for your testing vcunat. I’ve just pushed an other commit that should fix the failures you’ve observed and that are due to libiconv. I think that the second commit is independent from the first one and is useful on its own.

There is still one derivation that explicitly requires libiconv: vagrant. I don’t know how to fix it.
