From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Owncloud latest
Date: Thu, 22 Oct 2015 07:27:17 +0000
Message-ID: <10514.c150130937@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514#issuecomment-150130937
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not merge this, because to my experience upgrading the package is not enough if not tested the migration scripts from 7.x to 8.x. The migration scripts are not working here (probably NixOS related problem), therefore there are 2 ways to do this:
1. test and fix migration scripts
2. divide owncloud to owncloud7 and owncloud8 packages and maybe even nixos module (service), or just set owncloud package somewhere in module configuration

And one more thing, @aborsu does WebDAV works? I had problems with it on 8.x versions.
