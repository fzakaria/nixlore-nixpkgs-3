From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-updates: get evaluating again
Date: Tue, 11 Feb 2020 17:06:50 +0000
Message-ID: <79789.c584741506@nixpkgs.nixlore.dev>
In-Reply-To: <79789@nixpkgs.nixlore.dev>
References: <79789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79789#issuecomment-584741506
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> prettyprinter-1.6.1 is the latest version on Hackage.
>
> However, we frequently(?) get evaluation errors when we rely on
> packages like prettyprinter_1_6_0 existing.

This is true. The advantage of having those evaluation errors, however,
is that we are forced to re-visit those overrides and to check whether
they are still necessary etc. The approach you've chosen now is
convenient, but it comes with the risk of accumulating unnecessary cruft
in the 'extra-packages' section that is kinda tedious to clean up.

I guess there is no way to say that one or the other approach is better
in every case ... both have valid pros and cons. I think adding
extra-packages for such a case is fine as long as the comment states
clearly for which package and which version of that package the addition
was made so that other people can see later whether that entry might be
removed or not.
