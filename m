From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.littler: fix build
Date: Thu, 06 Dec 2018 16:13:41 +0000
Message-ID: <51282.c444928223@nixpkgs.nixlore.dev>
In-Reply-To: <51282@nixpkgs.nixlore.dev>
References: <51282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51282#issuecomment-444928223
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Second attempt.

Things changed:
- `which` is now a build-time not run-time dependency
- removed multiple outputs
- de-duplicated $out: bin and man now symlink into their R library locations
- clean up: removed script-tests since they aren't useful here
- left docs, examples and html in place since most other R packages do the same.

Now acceptable?
