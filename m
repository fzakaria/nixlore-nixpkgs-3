From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build dwarf fortress 0.44.12
Date: Thu, 20 Sep 2018 19:22:46 +0000
Message-ID: <46914.c423302444@nixpkgs.nixlore.dev>
In-Reply-To: <46914@nixpkgs.nixlore.dev>
References: <46914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46914#issuecomment-423302444
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be, that ` $out/data` already is a symlink. So it is no wonder that we can't edit it, as it is part of the original derivation. I'm not sure why that ever worked in the past, pkgs/build-support/buildenv/builder.pl hasn't been changed since there was an update to the dwarf-fortress derivation.

I think the easiest way would to create the `init.txt` file in a separate derivation and add it to `buildEnv.paths`.
