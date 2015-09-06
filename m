From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Some?) KDE apps not usable outside of full kde install
Date: Sun, 06 Sep 2015 18:23:22 +0000
Message-ID: <9680.c138107245@nixpkgs.nixlore.dev>
In-Reply-To: <9680@nixpkgs.nixlore.dev>
References: <9680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9680#issuecomment-138107245
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The biggest problem is the sycoca database, which is used by each KDE component to find its runtime dependencies: it is assumed to be per-user and mutable. Essentially, KDE applications live in this mutable-state database (very anti-Nix). My Qt 5.5 branch attempts to solve this by providing an immutable sycoca database for every application. The main annoyance (and the reason this update is so long delayed) is that I have to track down all the runtime dependencies by hand. At least it only needs to be done once! However, I don't expect to backport these improvements to KDE 4.
