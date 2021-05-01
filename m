From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relax code style checks in python testing driver's testScripts's
Date: Sat, 01 May 2021 16:41:54 +0000
Message-ID: <72964.c830659521@nixpkgs.nixlore.dev>
In-Reply-To: <72964@nixpkgs.nixlore.dev>
References: <72964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-830659521
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I researched and confirm black doesn't seem to allow disable only line lengths.
- I confirm also that the warning with `skipLint` is triggering false alarm (on me\*) and it is also extremly contxt free (Where is linting disabled? Does it hurt?)

\* it is a big red warning when passing tests. I immediatly assume that something with the test subject is wrong as opposed to the test instrumentalization, since this is what I'm on the lookout when running tests. My brain immediatly goes in high alert in search for an error in the test subject. It's a context mismatch.

---

Since they appear to be harmful, is removing black checks (entirely) until we come up with a better solution an option?

Please note, this is a trade-off decision. Unfortunately, It currently can't be made [pareto-efficient](https://en.m.wikipedia.org/wiki/Pareto_efficiency). But the current state is hurtful.

If no objection occurs within a few days, I'd feel compelled to assume consensus about a net gain associated with this decision and propose that change.
