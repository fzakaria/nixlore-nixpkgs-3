From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OracleJDK: use fetchurl instead of requireFile
Date: Wed, 25 Feb 2015 18:23:00 +0000
Message-ID: <6557.c76023134@nixpkgs.nixlore.dev>
In-Reply-To: <6557@nixpkgs.nixlore.dev>
References: <6557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6557#issuecomment-76023134
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So now, as there are distributions with automated downloading and distributions without, what should be policy for NixOS? Who could be asked for legal advice, FSFE?

On the technical side, there is already "config.whitelistedLicenses" in "pkgs/stdenv/generic/default.nix", could that be used to ask the user to accept an EULA? Or, should there be a more explicit option like "config.acceptedEULAs"?
Also, in nixos, there could be a module with descriptions that contain links to the actual EULAs.

For me, it would be very helpful if a general policy for NixOS could be agreed on.
I know of a few more packages that have similar EULAs, and I wanted to integrate those as well.

Concerning OracleJDK in particular, there is just a lot of software, especially enterprise grade software, that require OracleJDK, not OpenJDK. I don't know about the real difference between the two versions, but if possible, I would like to have an automated download for OracleJDK as well.
