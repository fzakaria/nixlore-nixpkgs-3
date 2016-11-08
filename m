From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers (port to 16.09)
Date: Tue, 08 Nov 2016 02:38:27 +0000
Message-ID: <19523.c259029006@nixpkgs.nixlore.dev>
In-Reply-To: <19523@nixpkgs.nixlore.dev>
References: <19523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19523#issuecomment-259029006
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my point of view this is in fact a regression. Yes, there was no test covering this functionality, which is indeed very unfortunate. But it was trivially & without hacks possible through the NixOS module system to enable and use the openvpn service in a NixOS container. This is not only a problem for VPN daemons but all services requiring special device nodes.

We've thus removed useful and expectable functionality in 16.09 compared to 16.03 without and an easy and natural way to override these restrictions using the module system. Classical regression IMHO.

Thanks for the test! LGTM in principle, could you please open another PR for that?

This commit does indeed touch a lot of chunks of code in the container code which also makes me feel a bit uneasy. I've checked the history of `nixos/modules/virtualisation/containers.nix` until the 16.09 branchoff and made the following observations:
- There were some cleanups to the code that is to be backported to 16.09 here. Specifically 69713a882ca0f3e1febf03c8f73b00d06d2cd2ae, a67b597b22b6572b08b0fbd875299a052efab02e, b6023f37ad981f8eacb57d49ce18f708b43adc43. As we didn't deprecate optionSet in 16.09 we don't need to backport as they provide no functional changes.
- Cherry-picking https://github.com/NixOS/nixpkgs/pull/18822 from master into 16.09 (which this PR does) yields no conflicts. :tada: 
- Before that PR, only b9df84cd4f6b70bdfa395a91dbf3d712adc7e18d with a fix d6ce2e4bcb586870ef11a295b1634649fed36667 changed code in containers.nix. These are completely independent of the other changes and can thus be ignored in the context of this PR.

Therefore I think it's safe and useful to backport this to 16.09. :+1:
