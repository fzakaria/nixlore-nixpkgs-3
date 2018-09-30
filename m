From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Sun, 30 Sep 2018 07:51:18 +0000
Message-ID: <47159.c425702159@nixpkgs.nixlore.dev>
In-Reply-To: <47159@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-425702159
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog nah, that was most likely a messed up state from the time we used autoconfig.

`{occ}/bin/nextcloud-occ upgrade` takes care of doing the migrations needed during an upgrade, and it's a no-op in case nothing is to do.

I was able to upgrade from 14.0.0 to 14.0.1 (in case that introduced DB migrations) using this module.

What's currently not tracked is upgrades of additionally installed "apps", but I'm not sure about the tooling for those anyhow. @globin, @fpletz, what are your thoughts on that? You seem to be using the saml app… Should we add support for installing apps through this nixos module in a followup PR?

@eqyiel :+1: for squahing this into three commits (module init, package bump, sendmail path), and then this should be good to go - and TBH, I'd love to see this backported for 18.09 as well :-)
