From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMaven: Check for authenticated attribute
Date: Thu, 26 Jul 2018 10:42:12 +0000
Message-ID: <44091.c408055644@nixpkgs.nixlore.dev>
In-Reply-To: <44091@nixpkgs.nixlore.dev>
References: <44091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44091#issuecomment-408055644
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure I follow ... authenticated is written out by mvn2nix, right?

`mvn2nix` writes `authenticated` for each dependency from a remote repository, at the same time as it writes the other information for that remote repository (such as URL). For local dependencies, `mvn2nix` does not write `authenticated` or any remote repository information because that information isn't available. Unfortunately, maven sometimes incorrectly reports remote dependencies as local dependencies (*). If `authenticated` is missing, that is usually the reason. Nix cannot fetch the dependency because `mvn2nix` thinks it is locally available, and so the builder will fail due to the missing dependency.

TL;DR: this pull request fixes evaluation, but not the build.

(*) For our purposes, the main reason maven reports remote dependencies as local dependencies is if they are cached locally. I consider this a serious flaw; caching should be transparent!
