From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Blink + dependencies: update 3.0.3 -> 3.2.0
Date: Tue, 10 Sep 2019 23:19:26 +0000
Message-ID: <68405.c530156584@nixpkgs.nixlore.dev>
In-Reply-To: <68405@nixpkgs.nixlore.dev>
References: <68405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68405#issuecomment-530156584
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that works. Took the latter option.
Note that I also changed the invocation in pkgs/top-level/all-packages.nix from

blink = callPackage ../applications/networking/instant-messengers/blink { };

to

blink = libsForQt5.callPackage ../applications/networking/instant-messengers/blink { };
