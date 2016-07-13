From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Wed, 13 Jul 2016 11:42:24 +0000
Message-ID: <16752.c232331093@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232331093
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I have been playing a bit and my memory is coming back. Certain Android build tools are shipped as 32 bit binaries https://code.google.com/p/android/issues/detail?id=82711. I don't think it's possible to support that with a normal package, which was why I started this PR in the first place. I think the actual fix (multiPkgs) got lost in the various "improvements" I made :blush:

The "no text" problem went away with Oracle JDK 8, I guess it works on NixOS due to some supporting environment variables. But that doesn't matter anymore given the 32 bit binaries.

For cleaning up state to test, be sure to remove `.android` and `.gradle` too.

I have a working thing that I should be able to push shortly.
