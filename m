From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/fail2ban: Add `actions` and `filters` options
Date: Tue, 22 Dec 2026 22:50:11 +0000
Message-ID: <565770.c7970740592@nixpkgs.nixlore.dev>
In-Reply-To: <565770@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770#issuecomment-7970740592
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222225011.LpE5xsoEvvt519QDCSJPljYZPIu206d8G9mn_uXBgUM@z>

I rebased onto the current master, which includes a fix for the bug when handling inline filters.

It also includes the ability to specify lists in inline filter configurations, which also applies to actions and filters since the underlying logic is part of the [`configparser`](https://docs.python.org/3/library/configparser.html#supported-ini-file-structure) module of the Python standard library.
I extended the ability to the new options and changed the examples and warnings about multi-line values to reflect this change.

Since the tests fail on the current master I included a fix.
