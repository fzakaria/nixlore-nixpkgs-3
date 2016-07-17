From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Owncloudclient build is failing on 16.03
Date: Sun, 17 Jul 2016 09:40:26 +0000
Message-ID: <17016.c233173613@nixpkgs.nixlore.dev>
In-Reply-To: <17016@nixpkgs.nixlore.dev>
References: <17016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17016#issuecomment-233173613
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xABAB this so said weakness is persistent in all linux deployments and not specific to nix. if the targets don't provide a unit-test, and we do have the `checkPhase` then we can't know if the software in question works.

also in regards to `GCC` fallback automation, hydra makes it pretty easy to compare previous builds to newer builds with changed dependencies. also it makes it easy to reproduce the build locally. but currently i don't know if there is any library making use of this knowledge, and i think it is mainly used manually ATM. 

that said, it would be nice to have a library to access the hydra results from nix-build and build-logs.
