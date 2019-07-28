From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5*: Enforce strict compatible version paths
Date: Sun, 28 Jul 2019 20:29:02 +0000
Message-ID: <65526.c515792721@nixpkgs.nixlore.dev>
In-Reply-To: <65526@nixpkgs.nixlore.dev>
References: <65526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65526#issuecomment-515792721
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible improvements:

 * Removing `qtCompatVersion` entirely.
 * Ensuring `qtCompatVersion` is composed only of `5.X.Y`, as right now an hypothetical `qtbase-5.x.y-1` could realistically cause `5.x.y-1` paths to be looked up into... which may not even be an issue in the end.
