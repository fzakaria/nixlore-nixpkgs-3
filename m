From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.99.3.2 -> 0.99.4
Date: Tue, 21 May 2019 00:30:13 +0000
Message-ID: <61721.c494195988@nixpkgs.nixlore.dev>
In-Reply-To: <61721@nixpkgs.nixlore.dev>
References: <61721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61721#issuecomment-494195988
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb A bugfix is not necessarily a good thing to backport, as a bugfix can potentially break a user's workflow. This is for instance how debian handles stability (backport only the patches that fix security issues). On the other hand, the [only current source of documentation](https://github.com/samueldr/rfcs/blob/c5076b0814040cfaa960c5af99ba6798311333f1/rfcs/0029-backports-team.md#backports-process) for nixpkgs' backports (though it wasn't written with this aim, so this list was not actually the topic of the RFC) states that “patch-level and minor-level updates” should be backported. Whether 0.99.3.2 -> 0.99.4 is a minor update is an open question -- semver states that 0.x versions are all assumed to be incompatible. Also, basing our decisions on just version numbers would be plain wrong, given that projects don't all use semver.

All that to say, the policy around backports and what is acceptable breakage is currently quite fuzzy. If you feel like writing an RFC to clarify the situation, it would most likely help! Such an RFC would make clear what the acceptable level of breakage is, and which kinds of bugfixes should be backported (all security fixes, fixes when the program doesn't run at all… cosmetic fixes? also, how to handle the cases when we don't have enough manpower to manually extract just the wanted fixes, and will just bump the version).

For now, until someone comes up with a concrete “my synapse breaks and wouldn't with this update” case (or if there's a security fix), I don't feel comfortable backporting this commit :)
