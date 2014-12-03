From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Wed, 03 Dec 2014 17:50:16 +0000
Message-ID: <3661.c65454759@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-65454759
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be happy to start work on merging back.  @vcunat Since our patch is rather large at this point, here's what I recommend the first change you accept be:

In every place where you mention `stdenv.gcc` (as well as a lot of other places that make reference to GCC), we simply want to mechanically change these to reference `stdenv.cc` instead.

If that is acceptable to you, I could make that change in master and it would eliminate half of our diff at least.
