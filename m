From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: build with gmime2 for now
Date: Thu, 19 Apr 2018 14:41:32 +0000
Message-ID: <39146.c382762315@nixpkgs.nixlore.dev>
In-Reply-To: <39146@nixpkgs.nixlore.dev>
References: <39146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39146#issuecomment-382762315
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me cite myself from the thread

> It fixes the SIGSEGV, but, as with my patch, without some more code
> around those NULLs `notmuch search --format=sexp --decrypt` simply
> produces empty bodies (`:body ()`) for suspect messages. That breaks
> rendering of those messages in `notmuch.el` (it fails with some
> exception and stops rendering the rest of the thread; which is better
> than rendering no messages in the thread, but still very far from
> ideal). This solution also doesn't print any content when it could (in
> case of an invalid signature).
>
> Compiling with gmime-3.0.1, on the other hand, works perfectly. It just
> shows that the signature is invalid and that's it, the rest of the
> message and the rest of the thread renders perfectly. The problem with
> gmime-3.0.1, as my other message still stuck in moderation shows, is
> that a lot of other tests fail with some silly differences in the
> produced JSONs.

Did you check that encrypted threads render correctly with gmime2? Last time I checked, they did not.
