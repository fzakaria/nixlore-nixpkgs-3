From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Mon, 26 Sep 2016 13:15:57 +0000
Message-ID: <18934.c249566236@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249566236
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The alternative is to use Nix to build that executable (because Emacs can't do it) and package.el to build the elisp mode (because Nix can't do it) and then use them together. Now, I suspect that approach would probably work fine most of the time, but honestly, if these two parts ever get out of sync and subsequently interact poorly in some way, then I sure as hell don't want to be responsible for diagnosing and debugging those symptoms because that is not going to be fun.

@peti This is what I am suggesting we do. If there are synchronization problems between the Elisp part and the native part, that is the responsibility of the package author. I know I must seem like the callous sort of distribution maintainer whose response to everything is, "Blame upstream!" But, we have to draw a line somewhere. I think if an Elisp package requires a particular version of a native executable, it's the package author's responsibility to check for that condition and inform the user if it's not satisfied.
