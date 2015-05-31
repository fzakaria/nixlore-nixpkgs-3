From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add whois from Debian and generalize mkpasswd build
Date: Sun, 31 May 2015 21:57:55 +0000
Message-ID: <7979.c107251439@nixpkgs.nixlore.dev>
In-Reply-To: <7979@nixpkgs.nixlore.dev>
References: <7979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7979#issuecomment-107251439
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I've tried using `overrideDerivation` but it seems to be impossible to override the `meta` attribute: https://github.com/NixOS/nixpkgs/blob/master/lib/customisation.nix#L38. Here is a gist with the code I tried: https://gist.github.com/fpletz/964c50edf0521843ead6.

Nevertheless, I've gone ahead and updated the pull request so that `mkpasswd` uses the shared attributes from `whois`, namely `src` and `preConfigure`, directly. Is it better this way?
