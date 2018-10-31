From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: avoid running the same hook twice
Date: Wed, 31 Oct 2018 20:27:17 +0000
Message-ID: <49552.c434835750@nixpkgs.nixlore.dev>
In-Reply-To: <49552@nixpkgs.nixlore.dev>
References: <49552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49552#issuecomment-434835750
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This won't work because it *is* the same hook that gives build cc `nativeBuildInputs` and regular cc `buildInputs`. One of those wouldn't get the deps then.~~

OH! it only applies in the unstrict deps case. Perfect! 

I guess all I'd ask for is more comments, explaining it's intentionally only for strictDeps=false / adding another TODO remove to match.
