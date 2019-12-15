From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: check-meta.nix doesn't work with insecure packages
Date: Sun, 15 Dec 2019 17:14:33 +0000
Message-ID: <73737.c565828152@nixpkgs.nixlore.dev>
In-Reply-To: <73737@nixpkgs.nixlore.dev>
References: <73737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73737#issuecomment-565828152
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages used to have to specify a `name = ` attribute to `stdenv.mkDerivation`, more recently `mkDerivation` seems to have developed the ability to assemble one from the `pname` and `version` attributes, so many packages now don't specify `name` directly.

It _appears_ that `allowInsecureDefaultPredicate` in `check-meta.nix` hasn't yet grown the ability to handle these packages and instead operates on a copy of this attr taken before its `name` has been generated.

Edit: think I've spotted the problem. PR incoming.
