From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.installer.simpleUefiSystemdBoot.x86_64-linux is broken
Date: Sat, 08 Feb 2020 00:04:57 +0000
Message-ID: <79304.c583667581@nixpkgs.nixlore.dev>
In-Reply-To: <79304@nixpkgs.nixlore.dev>
References: <79304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79304#issuecomment-583667581
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried bisecting again, but I think this result is also nonsense:
```
git bisect start
# good: [05962c4ad558b6802e64e8992aebf2dfc946d34e] Merge master into staging-next
git bisect good 05962c4ad558b6802e64e8992aebf2dfc946d34e
# bad: [51ac6731e0c370d47750f59072d67dc6537157df] Merge pull request #79354 from r-ryantm/auto-update/spdk
git bisect bad 51ac6731e0c370d47750f59072d67dc6537157df
# good: [45158b5c65ea064688d1bc0700420ef26f70116a] poetry2nix: 1.3.0 -> 1.4.0
git bisect good 45158b5c65ea064688d1bc0700420ef26f70116a
# good: [1e5cfc9cc88b3f11bca636069ea3aa1525a9c579] cointop: 1.4.1 -> 1.4.4
git bisect good 1e5cfc9cc88b3f11bca636069ea3aa1525a9c579
# bad: [d3bef573f97689dc5857554165e68be5fdaaf753] poppler: make note to check texlive before merging updates also
git bisect bad d3bef573f97689dc5857554165e68be5fdaaf753
# bad: [afc3d258249c3682992b094e4b7180a63cbf4c86] nixosTests.buildbot: Port to python
git bisect bad afc3d258249c3682992b094e4b7180a63cbf4c86
# good: [c9d6dee9e469fe752bacf3fb885e23e4e01e7b8f] nixos/locate: don't create /var/cache
git bisect good c9d6dee9e469fe752bacf3fb885e23e4e01e7b8f
# good: [19515cf7581be7578809bfae4b1ce104ef7d6f71] Merge pull request #79059 from r-ryantm/auto-update/python2.7-pdftotext
git bisect good 19515cf7581be7578809bfae4b1ce104ef7d6f71
# bad: [d63542035d9f035bce7c40869b895298d1ccc5f1] Merge pull request #79070 from r-ryantm/auto-update/python3.7-nest_asyncio
git bisect bad d63542035d9f035bce7c40869b895298d1ccc5f1
# bad: [20e0ec99428fb392960bdf46bf1a1b6cd44c4946] Merge pull request #79039 from r-ryantm/auto-update/python3.7-asyncpg
git bisect bad 20e0ec99428fb392960bdf46bf1a1b6cd44c4946
# good: [7088659bc3113317d506f5d15785ca4c371ba707] Merge pull request #79049 from r-ryantm/auto-update/python3.7-aiorun
git bisect good 7088659bc3113317d506f5d15785ca4c371ba707
# good: [f148eccf0de2d9b6f96d8ef01d862eff63bf2d10] Merge pull request #79048 from r-ryantm/auto-update/python2.7-django-picklefield
git bisect good f148eccf0de2d9b6f96d8ef01d862eff63bf2d10
# good: [fdd23ae6ef2060eec266160cb6c1a6efbedf237f] Merge pull request #78829 from r-ryantm/auto-update/SunVox
git bisect good fdd23ae6ef2060eec266160cb6c1a6efbedf237f
# bad: [3b4fc5b60fa1abfb4ed60361efca1cc9fa14e1e2] python37Packages.asyncpg: 0.20.0 -> 0.20.1
git bisect bad 3b4fc5b60fa1abfb4ed60361efca1cc9fa14e1e2
# first bad commit: [3b4fc5b60fa1abfb4ed60361efca1cc9fa14e1e2] python37Packages.asyncpg: 0.20.0 -> 0.20.1
```
