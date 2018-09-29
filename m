From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide `hunspell` dictionary with `fr_FR.dict`
Date: Sat, 29 Sep 2018 11:28:23 +0000
Message-ID: <46940.c425637880@nixpkgs.nixlore.dev>
In-Reply-To: <46940@nixpkgs.nixlore.dev>
References: <46940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46940#issuecomment-425637880
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thanks a lot for your detailed elaboration @symphorien!

I had a look at the Debian package, they ship `hunspell-fr` as "dependency package", so it depends on *one* of the available variants and is satisfied if one is installed (https://packages.debian.org/buster/hunspell-fr). When I try to install `hunspell-fr` on a fresh Debian VM, I get the classical variant which is declared at first in the package definition (https://salsa.debian.org/debian/hunspell-fr/blob/master/debian/control).

It seems as other distros don't share consensus about this either, however I'd change my PR to use `moderne` for now if both of you agree:)
