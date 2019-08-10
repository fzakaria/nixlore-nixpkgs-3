From: "brixen" <brixen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a package for Rubinius.
Date: Sat, 10 Aug 2019 15:41:02 +0000
Message-ID: <64457.c520158395@nixpkgs.nixlore.dev>
In-Reply-To: <64457@nixpkgs.nixlore.dev>
References: <64457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64457#issuecomment-520158395
X-GitHub-Login: brixen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais hi, thanks for your help on this!

If you see my comments [here](https://github.com/manveru/nixpkgs/commit/4266b9a507bdfafdf34bd7d6127fe83d84d38c9d) and [here](https://github.com/manveru/nixpkgs/commit/6870f99f1da1ddc3b1d6cb520e3c3629ae14fbea), the build should complete with those changes.

As for the specs running during package build, here are the issues:

1. we run the specs on Travis and those must pass before we tag a release;
2. there are numerous specs that depend on certain environment configurations (because Ruby is very hard to test for things that interact with the environment, like spawning new processes) and we won't be able to control that when a user installs on some arbitrary system;
3. the specs take at least a few minutes to run, and imposing that burden (not to mention use of resources like electricity) on every install does not seem prudent.

Of course, there will be issues found from time to time, and that's the unavoidable nature of software. Running the specs on install won't prevent that. Helping people get a version installed will broaden the number of people who can help with issues.

Since there's no PR actually associated with this ticket, would you like me to make a PR based on @manveru's patch and submit that?
