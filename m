From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs: build without the appliance
Date: Wed, 27 Feb 2019 03:25:31 +0000
Message-ID: <56448.c467709183@nixpkgs.nixlore.dev>
In-Reply-To: <56448@nixpkgs.nixlore.dev>
References: <56448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56448#issuecomment-467709183
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The good thing is that since this never built on Hydra, nothing must really be depending on it inside Nixpkgs, but this is also the bad thing, breakage could exist for external users.

Looking at the derivation, the appliance

 * Is used to enable checks in install phase
 * is linked to `$out/lib{,64}/guestfs`

Maybe it's possible to have our cake and eat it too, by somehow allowing this to happen after the derivation is built, allowing the lengthy build of libguestfs to be re-used with any appliance? (Though, thinking about it I'm willing to bet that `$out` is used to refer to that path :/) Any similar trickery in Nixpkgs to use as inspiration?
