From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1: make extensible
Date: Sat, 10 Nov 2018 20:26:11 +0000
Message-ID: <49723.c437618788@nixpkgs.nixlore.dev>
In-Reply-To: <49723@nixpkgs.nixlore.dev>
References: <49723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49723#issuecomment-437618788
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That problem should be fixed now. That was caused by my attempt to use `callPackages` instead of `callPackage`, which creates its own (int this case, incorrect) override function for each package.

I really would like someone knowledgeable in this area of nixpkgs to look at this PR. There are lots of package sets that follow a similar pattern to gstreamer, and very few provide an easy way to extend them in an overlay. Some of the larger packages sets such as perl and python packages use their own adhoc methods to allow overrides. `python` has the `packageOverrides` argument, while `perlPackages` has the `overrides` argument which both have different semantics. Even Python's `packageOverrides` [does not work well in overlays](https://github.com/NixOS/nixpkgs/issues/44426).

The more I think about it, the more I think we need a more standardized way to override/extend nested package sets.
