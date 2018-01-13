From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerabilty Roundup 32
Date: Sat, 13 Jan 2018 16:14:54 +0000
Message-ID: <33826.c357446773@nixpkgs.nixlore.dev>
In-Reply-To: <33826@nixpkgs.nixlore.dev>
References: <33826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33826#issuecomment-357446773
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix for ImageMagick (2017-17504) is part of 6.9.9-28, I just checked.  It's this commit: https://github.com/ImageMagick/ImageMagick/commit/ce3a586a43a7d13442587eb7f28d129557b6a135

I checked with a local clone of the repo, this fix is not mentioned in their changelog but commit history shows  it was fixed between -23 and -24.

I suggest we bump ImageMagick to latest anyway, I'll submit a PR doing so shortly.
( https://github.com/ImageMagick/ImageMagick/compare/6.9.9-28...6.9.9-33 shows the changes, almost entirely out-of-bounds accesses, heap-overflow, ...)

Actually found that one of the fixes is this: https://github.com/ImageMagick/ImageMagick/issues/927
which is for (CVE-2018-5248)[https://nvd.nist.gov/vuln/detail/CVE-2018-5248].
