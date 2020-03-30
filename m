From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Factor out fetcher of Maven dependencies
Date: Mon, 30 Mar 2020 01:27:01 +0000
Message-ID: <83725.c605736527@nixpkgs.nixlore.dev>
In-Reply-To: <83725@nixpkgs.nixlore.dev>
References: <83725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83725#issuecomment-605736527
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth
1. I'm aware, unfortunately it's the only method I could use to build the application, had no luck with mvn2nix nor mavenix. ~In fact the dependencies [change daily](https://github.com/jitsi/jitsi-maven-repository/commits/master) so it doesn't make sense to submit these packages to nixpkgs~. Except for hadoop all `sha256`s match btw.
2. Removed.

Agreed that this method is bad, however there's lack of alternatives. Perhaps we can name the function something like `impureFetchMavenDeps` to indicate that? I won't mind dropping this PR though.
