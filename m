From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Wed, 28 Sep 2016 18:01:23 +0000
Message-ID: <18934.c250247448@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-250247448
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure that it's realistically possible to push that to 16.09

The feature-merge window for 16.09 closed last month, I'm only discussing changes to master. I think it's safe to risk breaking master now because users can fall back from unstable to 16.09 without great difficulty.

> I propose merging the following as a start (it deprecates the use of callPackage in emacsPackages, really, but prints a long-ish warning)

Have you checked that this doesn't print a warning when you do `nix-instantiate`? Otherwise, `nix-env` will spew that warning even when the user isn't actually using `emacsPackages`. I've tried to deprecate packages this way before without success.
