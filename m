From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildenv: read propagated-user-env-packages line-by-line
Date: Mon, 24 Jul 2017 04:59:13 +0000
Message-ID: <27427.c317319578@nixpkgs.nixlore.dev>
In-Reply-To: <27427@nixpkgs.nixlore.dev>
References: <27427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-317319578
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Ah, I didn't realize that was an easy revert---I got confused with the Darwin problems I also caused which are less so. **edit** Ah but it causes a merge conflict with `staging` where I did do follow-up commits. I decided the hash-breakage is worse than that + pain of double mass rebuild---I'll deal with that tomorrow. [N.B this PR is still on staging; the merge conflict will for the next few hours prevent it making it to master and getting us in an inconsistent state.]

> propagates at least some of the problems directly into /nix/store

Woah. Ok that's real bad CC @edolstra. I'm reverting now.

> Which, by the way, is another reason to use buildEnv from nixpkgs in nix instead of the builtin buildenv, but I digress.

Well, it is interesting and not coincident that the breakage I cause both this this and Darwin `nix-env` stem from impurities. I would like to see some real solutions to the long-standing warts around both of those.
