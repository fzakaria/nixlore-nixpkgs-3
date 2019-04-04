From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: put the whole /run/current-system/sw as well in OPAM_USER_PATH_RO
Date: Thu, 04 Apr 2019 17:48:41 +0000
Message-ID: <58951.c479997543@nixpkgs.nixlore.dev>
In-Reply-To: <58951@nixpkgs.nixlore.dev>
References: <58951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58951#issuecomment-479997543
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, I've little knowledge on the opam world, so soliciting reviews from others more knowledgeable (check the commit logs eg.) might prove helpful!

I will note that this sounds suspect to me, and sort of antithetical. See eg. https://nixos.wiki/wiki/FAQ#I_installed_a_library_but_my_compiler_is_not_finding_it._Why.3F

Can you explain why this is something we want? As I understood the _other_ issue, it was preventing some use cases from even accessing libraries for builds made in a declarative fashion, but this seems far more prone to allowing accidental state leaks.
