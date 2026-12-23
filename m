From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: Fix meta
Date: Wed, 23 Dec 2026 17:52:18 +0000
Message-ID: <606511.c8002918022@nixpkgs.nixlore.dev>
In-Reply-To: <606511@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511#issuecomment-8002918022
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223175218.TwWP7e5kxqzQGkpTdspD0Lh4P-_EszrNoEq2c2tgUeQ@z>

> I found some package to check against, and for example `(postgresql.withPackages (p: [ p.postgis ])).meta.license.licenses` properly shows all three licenses now.

<del>I'm not entirely sure if I'm happy with `(postgresql.withPackages (p: [ p.postgis ])).meta.description` not mentioning the fact it's including some extensions, but should be perhaps fine otherwise?</del> (fixed by making it include the fact it has external extensions, and the `meta.name` of each)

Also not sure if we want all the `postgresql.withPackages` uses in nixpkgs to be by default directly maintained by whoever maintains `postgresql`. Perhaps they should be marked as maintained by the maintainers of all the packages it pulls, but that sounds even sillier.
