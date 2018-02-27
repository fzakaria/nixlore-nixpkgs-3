From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv3: pkg-config has a bogus path
Date: Tue, 27 Feb 2018 18:24:51 +0000
Message-ID: <35886.c368977019@nixpkgs.nixlore.dev>
In-Reply-To: <35886@nixpkgs.nixlore.dev>
References: <35886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35886#issuecomment-368977019
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess that'd require a `pkg-config` evaluator of some sort to handle definitions and substitution. You can just about chop off the lines before `Name:`, run it through bash, and look at what variables are set. I took a very quick stab at this, and had a bit of trouble with other shell variables showing up, so we could whitelist which variables to look at as you suggest, or have a heuristic for path-like values.
