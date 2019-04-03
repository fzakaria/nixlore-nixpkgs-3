From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: openjdk: 11.0.2 -> 12
Date: Wed, 03 Apr 2019 18:51:12 +0000
Message-ID: <58602.c479614263@nixpkgs.nixlore.dev>
In-Reply-To: <58602@nixpkgs.nixlore.dev>
References: <58602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58602#issuecomment-479614263
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also am of the opinion we should keep the LTS version of Java. Ideally, I think we would always have exactly two versions, and no more:

  - The current latest LTS version, always bumped as quickly as possible when a new major LTS comes out. This would currently be JDK 11 (and in the future, we would move to, uh, JDK 14 I guess, when that happens?)
  - The latest release of the JDK, no matter what it is. In this case, it would currently be JDK 12.

Occasionally, these two releases would coincide, for the 6 months following a new LTS release. (Whether or not `jdk` and `openjdk` pointed to the first one or second one is a matter of debate, I think, but I believe the above rule could be discussed beyond that.)

The main nice thing about this I think is that the release cadence of Nix and Java isn't always going to align. If the policy is we immediately stop supporting things after 6 months, and the NixOS release cycle is 6 months, then you will often reach situations where you have an EOL version of the JDK mid-release. Then, that version gets no more backports (for example, you may leave a multi-month window open with a security vulnerability). At least with a stable LTS version, users can be certain that they will have a package that won't be EOL'd mid release, and will also exist *between* Nixpkgs releases. I think this is valuable and not at all uncommon (several packages we ship have the stable/latest distinction such as this, and effectively follow this exact policy already).

Regarding Oracle's support policy, their new policy is effectively to gate patches to JDK versions after 6 months, which is unfortunate. But the thing is, LTS versions of the JDK generally have *wide* support among the community, for example by Red Hat and IBM. It is very likely for instance that JDK 11 will see many community patches over time, even if Oracle steps away after a set period. So I think we aren't taking a huge risk by keeping them around.

---

There are also other complications with our packaging. For example, what is Zulu doing here? It's really just the Azul-branded/supported version of OpenJDK, there is no actual meaningful technical difference -- but there are Nix packaging distinctions between the two that mean Zulu works in some places OpenJDK does not. Ideally we would fix these issues and get rid of Zulu as well, to keep the overhead lower.

There are also some other things I'd like to see but can't recall off the top of my head right now, like a new update of the bootstrap tarballs (since they're on JDK 10 which has been nuked), but that's another story...
