From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proposal/idea: setup-hook that scans for "unexpected" NT_GNU_ABI_TAG values
Date: Wed, 16 May 2018 18:29:46 +0000
Message-ID: <40578.c389620064@nixpkgs.nixlore.dev>
In-Reply-To: <40578@nixpkgs.nixlore.dev>
References: <40578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40578#issuecomment-389620064
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, we have this hack in pkgs/development/libraries/glibc/common.nix which affects the numbers:

oh yeah! Okay, tyvm for information.  That indeed probably explains the 3.2.0 paths-- and why I have so many :).

So would it be fair to say we currently require 3.2.0-esque kernels currently? (3.2.0+ OR heavily patched distribution kernels....?)

How about this:

* ABI tags should be avoided as much as possible (can't be wrong if don't exist)
* If set, should be <= 2.6.32 -- which may be changed in the future?

I don't mean we simply strip them out, at least not without considering "why" they're set commonly-- in case there is an important reason.

The inability to handle patched kernels elegantly is the consequence of this feature not really making sense for its intended purpose-- and why I'm advocating purging its use where possible.

And of course it'd be nice to work everywhere, forever! :P.
