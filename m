From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: purescript failing to build
Date: Wed, 20 Mar 2019 22:09:27 +0000
Message-ID: <53597.c475047863@nixpkgs.nixlore.dev>
In-Reply-To: <53597@nixpkgs.nixlore.dev>
References: <53597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53597#issuecomment-475047863
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’d prefer that Nixpkgs find a way to build against the dependencies specified by our stack.yaml rather than whatever happens to be in Nixpkgs.

@hdgarrood, it makes little sense for Nixpkgs to try and build packages in an environment other than Nixpkgs. It is no doubt possible to create a Nix expression that builds your package in an environment which you defined, but such a build is not going to make it into Nixpkgs itself. That would have to be user-supported build, e.g in the form of an overlay.
