From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildStackProject: fails downloading resolver
Date: Fri, 24 Nov 2017 16:06:24 +0000
Message-ID: <32005.c346859798@nixpkgs.nixlore.dev>
In-Reply-To: <32005@nixpkgs.nixlore.dev>
References: <32005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32005#issuecomment-346859798
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it makes sense: The nix sandbox doesn't allow networking for non-fixed-output derivations. As expected, turning off sandboxing makes it work: `nix-build --option build-use-sandbox false`

The resolver build dependencies should be downloaded with a fixed-output derivation instead, but I'm not sure how to do that. Will tinker with it though.
