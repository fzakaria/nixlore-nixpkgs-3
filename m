From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMaven: Check for authenticated attribute
Date: Thu, 26 Jul 2018 11:39:48 +0000
Message-ID: <44091.c408068678@nixpkgs.nixlore.dev>
In-Reply-To: <44091@nixpkgs.nixlore.dev>
References: <44091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44091#issuecomment-408068678
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, okay, gotcha -- that makes sense, thanks for figuring it out.  (And I agree it's a serious flaw in Maven!)

So in some sense it's yet another reason to use the `-Dmaven.repo.local=$(mktemp -d -t maven)` work-around proposed at https://github.com/NixOS/mvn2nix-maven-plugin/issues/5, I guess?

FWIW, I'm still not entirely convinced that a maven plugin is the right way to figure out the complete set of maven dependencies for a project, at least not without some upstream work on maven itself.  See discussion at https://github.com/NixOS/nixpkgs/issues/19741.

Maybe it's worth a post to the maven dev team's mailing list to try to figure some of this out with their help?  Even something general like "hey, what would it take to get maven to produce a lock file like `npm` can?" ...
