From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adds happstack-fastcgi with patches. Upstream developer has been contacted
Date: Wed, 01 Jan 2014 14:12:09 +0000
Message-ID: <1436.c31423461@nixpkgs.nixlore.dev>
In-Reply-To: <1436@nixpkgs.nixlore.dev>
References: <1436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1436#issuecomment-31423461
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would very much prefer if you'd apply that patch to a local copy of Nixpkgs for the time being. People who use Nix to install those packages expect to get a copy that's identical to what's available from Hackage. Adding non-standard extensions breaks that expectation. That's not a useful thing to do, IMHO. It's fine to patch Haskell packages, and it's fine to use Nix to install those patched packages on your system. But checking those patches into the master tree is a different matter, because that branch is used by hundreds of people from all over the world, and these people may not necessarily want the patch! I, for one, don't want patches applied to software I install unless the author of the package has already put some sort of "stamp-of-approval" on it.
