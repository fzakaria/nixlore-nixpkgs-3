From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Mon, 04 Jan 2021 04:24:59 +0000
Message-ID: <10874.c753748972@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-753748972
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As author of this issue, this looks like it's under control now. There's a single set of platform-specific attributes defined via https://github.com/NixOS/nixpkgs/tree/master/lib/systems and mostly everything uses those. Furthermore the arguments  ``localSystem`` / ``crossSystem`` to all-packages.nix are exactly the platforms exposed in ``stdenv.hostPlatform`` / ``stdenv.buildPlatform`` / ``stdenv.targetPlatform``. So the original issue of ``system`` overlapping with ``platform`` and things being scattered in ``stdenv`` is gone. Looking through the discussion I don't see anything that hasn't been resolved, so I'd say to close it, but I'll wait for @Ericson2314 to chime in as he did all of the work.
