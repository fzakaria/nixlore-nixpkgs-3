From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Wed, 05 Jul 2017 00:33:56 +0000
Message-ID: <27006.c312970688@nixpkgs.nixlore.dev>
In-Reply-To: <27006@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#issuecomment-312970688
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh @0xABAB @MostAwesomeDude I redid the whole package, putting everything into a single derivation, abandoning the 'providing different versions by default' thing. While it was a cool idea, it's not the right thing to do.

I fixed every mentioned flaw of previous review comments, except what @0xABAB said regarding the generation of the `version.h` file which might not work forever. Since this package is in a pretty inactive phase I doubt it will ever get so much attention to get this changed (and even if it does, I'll fix it then).

One big drawback of how its done now is that since everything (both cli and gui part) gets built using `callPackage_i686`, it uses 32bit everything for python, which isn't needed at all. If somebody knows how to fix this, let me know, I'll think about it some more too.
