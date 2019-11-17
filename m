From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin bug on Hydra
Date: Sun, 17 Nov 2019 10:36:27 +0000
Message-ID: <66811.c554732862@nixpkgs.nixlore.dev>
In-Reply-To: <66811@nixpkgs.nixlore.dev>
References: <66811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66811#issuecomment-554732862
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the other ticket where I wanted to disable building of swift-corefoundation.

> BUT, I don't think this PR helps as-is. The problem of the breakage is that so many packages depend on this package ATM.

> CoreFoundation is part of the stdenv so this is kind of pointless. 

Right. If it means the stdenv and thus none of the Darwin packages build anymore on Hydra, then unless we're going to fix it, then removing it from the Hydra job is exactly what should be done IMO. What's the point of attempting to build it if we know it is going to fail 9/10 times, and in effect blocks channels from advancing?

> The only workaround I can think of at the moment is retrying the build phase similar to my reproduction snippet, but that's pretty horrible.

Sounds indeed horrible, but unless another solution can be thought of, it seems to me to be the only way forward to support Darwin. We cannot continuously monitor and press restart while it is blocking staging-next and channels.
