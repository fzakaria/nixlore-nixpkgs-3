From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Upgrade md5 and sha1 to sha256 across Python
Date: Fri, 11 Mar 2016 22:22:15 +0000
Message-ID: <13845.c195576643@nixpkgs.nixlore.dev>
In-Reply-To: <13845@nixpkgs.nixlore.dev>
References: <13845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13845#issuecomment-195576643
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolutely not!

:smile: 

 The way I did the update was downloaded the package, asserted the md5sum matched the existing sum, and then calculated the sha256 to replace it.

I'm running `nox-review pr 13845` to make sure they build, and I'm assuming that'll be done sometime next week... ;)

This package upgrade: https://github.com/grahamc/nixpkgs/commit/53d31634ed5a4f949f661f3999333f6a1ea5ca71 is only used by https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L23750-L23775, which hasn't been updated since 2014.
