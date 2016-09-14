From: "travisbhartwell" <travisbhartwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build gtk2hs-buildtools with latest nixos-unstable
Date: Wed, 14 Sep 2016 23:24:14 +0000
Message-ID: <18586.c247187400@nixpkgs.nixlore.dev>
In-Reply-To: <18586@nixpkgs.nixlore.dev>
References: <18586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18586#issuecomment-247187400
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, that was my problem.  I thought I had updated my compiler references in the right place to use the latest default compiler in nixos-unstable, but I was still referencing ghc7103.  Updating it to use ghc801 made things work.

So this bug can be closed if it is known that `gtk2hs-buildtools` will not build on ghc7103.
