From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.3.20 -> 10.4.10
Date: Thu, 02 Apr 2020 23:59:34 +0000
Message-ID: <74486.c608154664@nixpkgs.nixlore.dev>
In-Reply-To: <74486@nixpkgs.nixlore.dev>
References: <74486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74486#issuecomment-608154664
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm I do not.

I have spent some more time thinking about this PR recently and propose the following:
- [ ] ~~rebase and update this PR to `mariadb` `10.4.12`, include any other dependencies updates like those @Izorkin described (see comment about `mariadb-galera` requirements) and then merge **as soon as possible**~~
- [x] ship `mariadb` `10.4.x` series with NixOS `20.09`
- [x] immediately after NixOS `20.09` is released update `mariadb` to `10.5.x` in `master`
- [x] ship `mariadb` `10.5.x` series with NixOS `21.03`

We should probably avoid skipping a major release of `mariadb` as we don't know what sort of consequences that might have for all of our users and the various configurations they may have.

Does this sound reasonable? ping @callahad @flokli @florianjacob @Izorkin @matthewbauer @ryantm @thefloweringash @thorstenweber83 as potentially interested parties.
