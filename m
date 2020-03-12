From: "lazka" <lazka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.6.1 -> 3.6.3
Date: Thu, 12 Mar 2020 08:23:57 +0000
Message-ID: <82377.c598063330@nixpkgs.nixlore.dev>
In-Reply-To: <82377@nixpkgs.nixlore.dev>
References: <82377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82377#issuecomment-598063330
X-GitHub-Login: lazka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I guess there’s a trade off to be made here. Fix the CVEs and break packages, or don’t? Cc @FRidh @hedning @lazka.

We have worked around all the issues in gtk upstream and the latest gtk release should work fine with latest libsass/sassc. I can't speak for other projects, but I'd guess external gtk themes which haven't had an update since then and which usually started as a fork of the upstream theme are probably still broken.

edit:[ 3.6.3 is also in Debian testing](https://tracker.debian.org/pkg/libsass) since today, so we should expect other projects to hit those problems and maybe release fixed versions in the near future.
