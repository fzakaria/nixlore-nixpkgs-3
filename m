From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-env -i emacs" installs "emacs-2048-game-20151026.1433"
Date: Wed, 13 Jan 2016 16:53:54 +0000
Message-ID: <12353.c171362193@nixpkgs.nixlore.dev>
In-Reply-To: <12353@nixpkgs.nixlore.dev>
References: <12353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12353#issuecomment-171362193
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could ...
1. remove `recurseIntoAttrs` from the Emacs package set to avoid these kind of conflicts altogether or
2. prepend an underscore `_` to every package name that begins with a digit.

Option (1) is what I chose for the Haskell package set.
