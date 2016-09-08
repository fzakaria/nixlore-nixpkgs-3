From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libagar: init at 1.5
Date: Thu, 08 Sep 2016 15:49:53 +0000
Message-ID: <18070.c245643244@nixpkgs.nixlore.dev>
In-Reply-To: <18070@nixpkgs.nixlore.dev>
References: <18070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18070#issuecomment-245643244
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would I want to install the tests separately?

agartest isn't unit tests. It's a demo. A separate binary that showcases the different widget for you to test the correct operations of the library and test out themes and the likes.

Practically speaking, It's useless if someone just wants to run a program that happens to depend on agar. At the same time, it's useful for a programmer who want to evaluate the library.

> If you want to prevent building on Hydra, use hydraPlatforms = []. The priority system has to do with how collisions are resolved.

Ops! I'll get right on it. Though, I'd much preferred it if hydra would just prioritized libagar lower on the queue instead. There's not a whole lot of stuff out there using it (an ebook reader there... a CAD program here... Checkout https://github.com/search?q=libagar&type=Code for a raw feel) and none of those are in Nix so I wouldn't want to burden hydra needlessly. But at the same time, I want hydra to at least give it a courtesy compile if it has nothing better to do ;)
