From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: 1.0.1 -> 1.2.0
Date: Fri, 26 Jul 2019 15:22:31 +0000
Message-ID: <65412.c515495654@nixpkgs.nixlore.dev>
In-Reply-To: <65412@nixpkgs.nixlore.dev>
References: <65412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65412#issuecomment-515495654
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for hijacking this PR, this is not an issue with this PR itself, it's much larger.

We're accepting more and more packages using `buildGoModule` in nixpkgs even though there is an expressed intent to restrict what we can do with fixed output derivations.
This is at odds and I can't see much reason we keep accepting packages being converted over and making any future efforts to restrict FODs more difficult.

I'd like us to stop accepting new packages that are abusing FODs and start working on gradually removing these abuses.
See https://github.com/NixOS/nix/issues/2270.

cc @Mic92 @kalbasit
