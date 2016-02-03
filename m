From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] [WIP] Nix Java/Maven environment
Date: Wed, 03 Feb 2016 01:05:38 +0000
Message-ID: <12770.c178931763@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770#issuecomment-178931763
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus You use mvn2nix-maven-plugin to generate a dependency specification, which build-maven uses to fetch all dependencies and build a full .m2 repo in the store (symlinks have worked fine for me, I'm not sure what issue you've had) and then build the jar into the store. But you can also just use the repo-building function if you want to. Currently it fetches binaries for the dependencies, but it could in principle do builds transitively.
