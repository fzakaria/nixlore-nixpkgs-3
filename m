From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use GHC 7.10.1-RC2 with xmonad (or any environment)
Date: Wed, 28 Jan 2015 13:35:23 +0000
Message-ID: <6015.c71835162@nixpkgs.nixlore.dev>
In-Reply-To: <6015@nixpkgs.nixlore.dev>
References: <6015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6015#issuecomment-71835162
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am indeed interested in such cases but this one is something we can not fix easily: before GHC 7.10.x, the non-determinism occured often. This means that your GHC 7.10.x was bootstrapped with a compiler that produced ‘unexpected’ ABI hashes: it is just the 7.8.4 (and earlier) problem applied to GHC 7.10 core libs. So as peti says, the only thing you can do is get rid of that build and try again, preferably getting a binary from Hydra or whatever cache you use. Once you obtain a GHC 7.10.x with ABIs expected by rest of packages, it should be smooth sailing: if you have ABI problems compiling stuff with GHC 7.10 itself then that is of great interest to me and I would love to hear about it, get the contents of the relevant store paths and any further info.

I don't really see a way out of this particullar issue except trying until you get good hashes for your 7.10. We could do something like compile our 7.10 with a binary 7.10 but that seems a bit silly.

The GHC Trac number is 4012 if you're interested in looking at the problem.
