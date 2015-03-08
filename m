From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 5 Kicker is missing a dependency
Date: Sun, 08 Mar 2015 18:37:23 +0000
Message-ID: <6581.c77766514@nixpkgs.nixlore.dev>
In-Reply-To: <6581@nixpkgs.nixlore.dev>
References: <6581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6581#issuecomment-77766514
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a consequence of the new split Qt 5.4 expressions. Upstream isn't very good about checking for specific Qt submodules, so we sometimes have missing dependencies. I will go ahead and make all the packages depending on Qml or Quick require GraphicalEffects.
