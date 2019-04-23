From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Tue, 23 Apr 2019 20:40:10 +0000
Message-ID: <8247.c485965735@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-485965735
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly.  I know almost nothing around p11-kit, but I can see a risk... these patches we now have are fairly simple (to write and maintain).  Adding support to p11-kit is likely to be upstreamable, but it would surely be significantly more complex.

Looking a bit more, I see [this Fedora plan](https://fedoraproject.org/wiki/Features/SharedSystemCertificates) is very close and completed years ago &ndash; it doesn't seem ideal e.g. in the way OpenSSL is handled, but perhaps there's been some improvement since.

As noted multiple times, non-NixOS is quite a complication, as there we'd like to use a trust store that we do not control (while sharing the binaries with NixOS).  I mean, on NixOS we only rarely need to use these overriding variables (and they still aren't defined by default); our gnutls didn't even recognize any so far.
