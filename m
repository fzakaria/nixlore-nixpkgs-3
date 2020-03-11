From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Wed, 11 Mar 2020 10:20:15 +0000
Message-ID: <79975.c597551751@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-597551751
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We're now done with all of the update PRs! Every package has either been upgraded on master, or has an open PR fixing/upgrading/removing it.

First of all, thanks a lot for the effort!

> I think it probably makes sense to backport the new cargo fetcher implementation to 20.03 now. The main motivation in doing so would be to make it easier to backport Rust updates to 20.03, since right now a maintainer has to re-run the build to re-compute the cargoSha256 after cherry-picking the commit from master to 20.03.

As I stated previously, I'm a bit skeptical about backporting this already. The implementation is rather new and I'm afraid that we'll encounter further regressions that have to be fixed on stable branches as well. For now I think it's better to leave this on master to stabilize.

> Note that this isn't a forced option; we can keep the old fetcher on 20.03 if we want to, it's just inconvenient for maintainers cherry-picking backport commits if we do so.

I personally disagree here: this is not the first time where those fixed-output hashes need to be recomputed when backporting and IMHO every maintainer who backports patches should ensure that the hashes are correct.

Also, what if one of the next cargo versions we'll have on unstable changes some behavior that doesn't break anything, but will result in different hashes? (we had this issue about a year ago after a `cargo-vendor` update for instance).
