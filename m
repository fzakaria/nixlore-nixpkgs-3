From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build profiling libraries in 'haskellPackages' by default?
Date: Tue, 28 Feb 2017 14:09:57 +0000
Message-ID: <22340.c283048389@nixpkgs.nixlore.dev>
In-Reply-To: <22340@nixpkgs.nixlore.dev>
References: <22340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22340#issuecomment-283048389
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's hard to decide which one solution is best. After some thought, I lean towards enabling profiling library builds by default in the upcoming `17.03` release branch (but not in `master`). The rationale for that choice is that I assume "end-user types", who benefit the most from this change, to be most likely using the release branch rather than following git `master`. People who follow git `master`, on the other hand, I assume to be able to accomplish whatever they need by means of overriding the default configuration.

Having profiling enabled by default gives more convenience to normal users, but it's a disadvantage for power users who want to create their own, minimal installations for production. Again, here I assume that those people know how to override the configuration in order to do exactly what they need.

I'm sure this is not the best solution, but I can't think of any better one.
