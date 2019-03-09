From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers: reload fails with user namespace enabled
Date: Sat, 09 Mar 2019 11:45:10 +0000
Message-ID: <57087.c471170155@nixpkgs.nixlore.dev>
In-Reply-To: <57087@nixpkgs.nixlore.dev>
References: <57087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57087#issuecomment-471170155
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

had issues with enabling user namespaces when working on my own take on `nixos-container` and if I recall correctly it had to do with the fact that mounting stuff from the host into a user namespace doesn't work well or had issues with permissions.  See comment I left here in my own rewrite of `nixos-container`

https://github.com/arianvp/nixos-stuff/blob/293aa02546fa87ef8cedc4943e9fa2655857f027/modules/containers-v2.nix#L71

Basically the way we mount nix store and gcroots doesn't work well with user namespaces

So I came to the same conclusion that unpriveleged NixOS containers isn't possible
