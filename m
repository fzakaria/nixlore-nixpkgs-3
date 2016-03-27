From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Sun, 27 Mar 2016 22:33:16 +0000
Message-ID: <10851.c202162570@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-202162570
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 

>  I'd think we only need to swap out run-time dependencies on packages that are already built prior to the security update.

How would you know that packages are already built, without relying on the content of the nix-store?
How would you guarantee to have the same hashes if you are not building the same things?

Note, the patching mechanism is a not used on derivation where none of the dependency changed.

> Keep the vanilla and secure fix-points around. When building a secure fix-point, check if it's vanilla versions is built, and if so swap out the known runtime deps and use that as the official secure build. 

How would you check that if you intent to deploy this new configuration on another computer?  Would you have to specify the remote, such that we can inspect its nix store?
