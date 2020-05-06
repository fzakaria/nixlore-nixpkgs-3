From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnijfilter-common: add generic build method for Canon printer drivers (help needed)
Date: Wed, 06 May 2020 16:00:31 +0000
Message-ID: <87083.c624736825@nixpkgs.nixlore.dev>
In-Reply-To: <87083@nixpkgs.nixlore.dev>
References: <87083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87083#issuecomment-624736825
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh thanks, that's a good hint :) maybe it's possible to make each printer model its own derivation?

I think initially we should just replicate what the Gentoo overlay does and have packages supporting multiple printers (since most users will just get it from Hydra anyway). We should also have some nixos module that selects the appropriate package for your printer.

Then for v2, we could move to the approach suggested [here](https://github.com/NixOS/nixpkgs/pull/65469#issuecomment-615351127) where the common part is built separately and each printer has its own package.
