From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't automatically login to KDE wallet
Date: Sun, 29 Sep 2019 18:44:54 +0000
Message-ID: <68316.c536329656@nixpkgs.nixlore.dev>
In-Reply-To: <68316@nixpkgs.nixlore.dev>
References: <68316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68316#issuecomment-536329656
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what's happening so I'll run a git bisect on it.

```
git bisect start
# bad: [4e60699fa727e4a0f9a3e78948012f86da32cfef] Merge pull request #67858 from flokli/local-fs-target-services
git bisect bad 4e60699fa727e4a0f9a3e78948012f86da32cfef
# good: [d2c3c1f2bb169b15d649177865cb7cd9fc60459b] ocaml-ng.ocamlPackages_4_08: 4.08.0+rc2 -> 4.08.0
git bisect good d2c3c1f2bb169b15d649177865cb7cd9fc60459b
# bad: [ddf38a8241089d79c3bcd1777781b6438ab88d84] Merge pull request #65002 from matthewbauer/binfmt-wasm
git bisect bad ddf38a8241089d79c3bcd1777781b6438ab88d84
# bad: [34eebf6844dd1b4783112b20271ccd27db4362be] Merge master into staging-next
git bisect bad 34eebf6844dd1b4783112b20271ccd27db4362be
# good: [4708662ebea8422156637c5bf50a46db34e69e4c] python37Packages.mahotas: 1.4.5 -> 1.4.7
git bisect good 4708662ebea8422156637c5bf50a46db34e69e4c
```
