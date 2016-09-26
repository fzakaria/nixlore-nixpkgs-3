From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Mon, 26 Sep 2016 12:22:44 +0000
Message-ID: <18934.c249554966@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249554966
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In general, I don't think emacs packages are as tightly tied to the binaries they need as @peti suggests.

It is true that this case is rare. Nonetheless, these cases _do_ exist and I wonder what the recommended way of dealing with them could be. structured-haskell-mode has two components: the structured-haskell-mode executable and the elisp library that implements the actual Emacs mode on top of it.The elisp code also depends on `haskell-mode`, which is a pure elisp library. This means that when we compile shm's elisp library, we have to pick some version of haskell-mode to pass in as a build input. Now, if haskell-mode is not a part of Nixpkgs any more, where does that build input come from? To compile shm's elisp mode reliably, we need all transitive dependencies of that package available in Nixpkgs, which might be a non-trivial number (although I'm just guessing, I haven't checked).

The alternative is to use Nix to build that executable (because Emacs can't do it) and package.el to build the elisp mode (because Nix can't do it) and then use them together. Now, I suspect that approach would probably work fine most of the time, but honestly, if these two parts ever get out of sync and subsequently interact poorly in some way, then I sure as hell don't want to be responsible for diagnosing and debugging those symptoms because that is not going to be fun.
