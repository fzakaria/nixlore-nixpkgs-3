From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade default gcc to 7.x
Date: Sun, 12 Nov 2017 18:20:19 +0000
Message-ID: <27794.c343756262@nixpkgs.nixlore.dev>
In-Reply-To: <27794@nixpkgs.nixlore.dev>
References: <27794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27794#issuecomment-343756262
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time on this now, fixing the larger failures, and it starts looking reasonable.  We now have binaries for most x86_64-linux packages and aarch64-linux is in progress now, so feel free to join testing and fixing.  I might merge to master during the next weekend.

There will still be hundreds of individual failures, but I can't afford to spend time fixing everything myself, and my experience is (unfortunately) that it's not easy to get participation from more than a couple people _before_ merging the failures to master...

Most of the failures are caused by new warnings for packages that explicitly force warnings into errors, and these are easy to work around by ignoring those warnings.
