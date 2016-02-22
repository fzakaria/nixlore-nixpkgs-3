From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs overrides user-set colors
Date: Mon, 22 Feb 2016 23:03:39 +0000
Message-ID: <12704.c187429558@nixpkgs.nixlore.dev>
In-Reply-To: <12704@nixpkgs.nixlore.dev>
References: <12704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12704#issuecomment-187429558
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fail to see how this can be a nix/nixos issue. AFAICS, neither
`pkgs/build-support/emacs`, nor `pkgs/applications/editors/emacs-24`
mention color themes.

Applying different color themes in succession is Emacs does produce
strange results because theme settings are mutable variables and most
`color-theme-whatever` override only some of the variables. That's,
regretfully, just how it works in Emacs.

Also of note is the fact that most color themes in `color-theme` package
use outdated variable names (which, regretfully, very often are not
aliased to their new names) for those mutable settings, which means most
of them give results that are different from that their authors
originally intended. (My hypothesis, without looking at the definitions
you mention, is that this case is exactly what happens on your config.)

Some considerable time ago I too became perplexed with all this and I
simply copy-pasted the definitions of my couple favorite themes to my
`init.el` and fixed them to use the new variable names (with the help of
`describe-varible` and friends), also changing them somewhat to my
likening in the process.
