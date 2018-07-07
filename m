From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: All boot libraries get added to pkgdb
Date: Sat, 07 Jul 2018 10:16:31 +0000
Message-ID: <42069.c403204998@nixpkgs.nixlore.dev>
In-Reply-To: <42069@nixpkgs.nixlore.dev>
References: <42069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42069#issuecomment-403204998
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I was lazy when I wrote that code originally in the generic builder, and now that choice has come back to bite us. :-( The proper solution would have been to compute all those paths statically at evaluation time and to use `lib.closePropagation` directly, like the ghc wrapper does.
