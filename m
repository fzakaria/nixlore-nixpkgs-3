From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.03] gnupg: change default keyserver to non-SKS
Date: Sun, 30 Jun 2019 22:40:48 +0000
Message-ID: <63964.c507073296@nixpkgs.nixlore.dev>
In-Reply-To: <63964@nixpkgs.nixlore.dev>
References: <63964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63964#issuecomment-507073296
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some context. Current default keyserver (SKS pool) allows for certificate poisoning attacks which can [effectively brick user's GnuPG installation](https://dkg.fifthhorseman.net/blog/openpgp-certificate-flooding.html). Attack is based on adding tens of thousands of signatures to the key, at which point, when user ends up importing the key (including unwillingly, via `gpg --recv`) GnuPG operations may require up to 10 minutes of CPU time: https://dev.gnupg.org/T4592#127389

The problem lies with SKS not having any rate limiting and exacerbated by SKS accepting arbitrary OpenPGP packets, including cryptographically invalid packets, including non RFC compliant packets. There are a few similar attacks documented on [SKS BitBucket](https://bitbucket.org/skskeyserver/sks-keyserver), and there are likely more. SKS is not being maintained at this point, so this is unlikely to get fixed.

https://keys.openpgp.org is more resistant to these kinds of attacks, at cost of losing capability to synchronize between servers. It is a [Hagrid](https://gitlab.com/hagrid-keyserver/hagrid) keyserver instance that is being run by [Sequoia](https://sequoia-pgp.org/), [OpenKeychain](https://www.openkeychain.org/) and [Enigmail](https://www.enigmail.net/index.php/en/) developers.
