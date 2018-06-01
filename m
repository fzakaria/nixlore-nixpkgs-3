From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Fri, 01 Jun 2018 20:13:12 +0000
Message-ID: <41147.c393996540@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-393996540
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that there is unfortunately no way to actually check if `builtins:fetchurl` is available, as the version of Nix used to evaluate the expressions is not necessarily the same as the version of the nix store builder. Indeed, you can instantiate a derivation on one machine, copy it to another, and build it there... So I'm not sure the version checks gain us much. We should just decide as a community when it's OK for nix 2.0+ store features, like builtins:fetchurl and structured attrs, are OK in nixpkgs.
