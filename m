From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: Add prefetcher for github
Date: Tue, 22 Sep 2015 14:51:34 +0000
Message-ID: <9978.c142311895@nixpkgs.nixlore.dev>
In-Reply-To: <9978@nixpkgs.nixlore.dev>
References: <9978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9978#issuecomment-142311895
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-prefetch-url does not work here, it generates the wrong hash (because fetchFromGithub uses fetchzip & the hash is of the unpacked contents). And nix-prefetch-zip does not work because it generates the wrong name from the URL.

nix-prefetch-git does work, but I imagine it's slower than downloading a tarball.
