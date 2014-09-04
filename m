From: "mbravenboer" <mbravenboer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Thu, 04 Sep 2014 08:11:21 +0000
Message-ID: <3661.c54427902@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-54427902
X-GitHub-Login: mbravenboer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! Looks like this will be very useful.

One small comment: I looked into clang++ for boost as well, and the patch that we now apply is probably not the right fix. There was a guy who wrote this patch for 1.55, but it looks like it simply a missing define. This has been fixed in 1.56, see https://svn.boost.org/trac/boost/ticket/9773 . Perhaps we can drop the patch and use the define? (or update, although 1.56 just came out)
