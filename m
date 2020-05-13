From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi build fails
Date: Wed, 13 May 2020 11:28:50 +0000
Message-ID: <86770.c627921331@nixpkgs.nixlore.dev>
In-Reply-To: <86770@nixpkgs.nixlore.dev>
References: <86770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86770#issuecomment-627921331
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just encountered this as well and ran a bisect between 22a3bf9fb9edad917fb6cd1066d58b5e426ee975 (which I have as latest generation on my kodi machine) and latest master (at time of starting the bisect: 42c85f251da799548a9d0f445b981ee22733d68c).

I have concluded that the commit that broke kodi was cd00bc2ccd329744228be9ef3f979258947ccf4c which was merged in #84695.

Not sure why though...

Here's my bisect log:
```
# bad: [42c85f251da799548a9d0f445b981ee22733d68c] Merge pull request #87613 from VirtusLab/git-machete-2.14.0
# good: [22a3bf9fb9edad917fb6cd1066d58b5e426ee975] Merge pull request #85142 from sternenseemann/mirage-crypto
git bisect start 'master' '22a3bf9fb9e'
# bad: [5fda26c3d0ac3f14d884d81482bd75325db683ea] Merge pull request #86628 from peterhoeg/f/unar
git bisect bad 5fda26c3d0ac3f14d884d81482bd75325db683ea
# bad: [1a6bd2bcdc230cdf4f8247f9a52bf37b546382ca] Merge pull request #82313 from iAmMrinal0/update/rescuetime
git bisect bad 1a6bd2bcdc230cdf4f8247f9a52bf37b546382ca
# bad: [99fdbf80c69cbfed2d034010fd02abab10cf43d2] Merge pull request #85816 from ngerstle/bump-keycloak
git bisect bad 99fdbf80c69cbfed2d034010fd02abab10cf43d2
# good: [9aa4a4c7221f381fafdb2fb7d715409774bcde1e] texlab: 1.10.0 -> 2.0.0 (#85700)
git bisect good 9aa4a4c7221f381fafdb2fb7d715409774bcde1e
# bad: [19de59a9bec006c712470f2bfa48bf420c0199b1] Merge pull request #85334 from flokli/systemd-mainline2
git bisect bad 19de59a9bec006c712470f2bfa48bf420c0199b1
# bad: [940c35568bc2fa135eafe0817027c765d9840469] Merge pull request #84485 from xfix/bash-completion-update
git bisect bad 940c35568bc2fa135eafe0817027c765d9840469
# good: [edc1fdd2111a8efe027e8c5d64732d3a94fc046b] Merge pull request #84800 from r-ryantm/auto-update/btrfs-progs
git bisect good edc1fdd2111a8efe027e8c5d64732d3a94fc046b
# bad: [597b1d9e2c41067f79a8f78045ac361929fa3ec1] Merge pull request #84695 from hedning/gnome-3.36.1-staging
git bisect bad 597b1d9e2c41067f79a8f78045ac361929fa3ec1
# bad: [247bddd3116917c00470c4da296f1c1c2fd38136] gobject-introspection: 1.64.0 -> 1.64.1
git bisect bad 247bddd3116917c00470c4da296f1c1c2fd38136
# bad: [95abd75a5940e2e066bbe6ced2cdb9300a722607] librsvg: 2.48.0 -> 2.48.2
git bisect bad 95abd75a5940e2e066bbe6ced2cdb9300a722607
# bad: [cd00bc2ccd329744228be9ef3f979258947ccf4c] atk: 2.35.1 -> 2.36.0
git bisect bad cd00bc2ccd329744228be9ef3f979258947ccf4c
# first bad commit: [cd00bc2ccd329744228be9ef3f979258947ccf4c] atk: 2.35.1 -> 2.36.0
```
