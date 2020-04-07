From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] notmuch: set emacs off by default
Date: Tue, 07 Apr 2020 19:47:22 +0000
Message-ID: <84610.c610585311@nixpkgs.nixlore.dev>
In-Reply-To: <84610@nixpkgs.nixlore.dev>
References: <84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84610#issuecomment-610585311
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar in your case, the build still failed because `share/` wasn't empty after moving docs - as the emacs lisp stuff still was inside.

In fact, you can tell notmuch to put emacs lisp files into another location by the `--emacslispdir` `configureFlag`. If you then also move `notmuch-emacs-mua`, you end up eliminating all references to emacs in the `out` derivation.

I pushed a commit doing that, and cherry-picking the bash completion commit to https://github.com/flokli/nixpkgs/tree/notmuch-multiple-output.
