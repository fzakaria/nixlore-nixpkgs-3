From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Sat, 02 Jun 2018 06:51:53 +0000
Message-ID: <41147.c394063897@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-394063897
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's true, but `fetchurl` is also being used by packages that are based on bundix/node2nix/mvn2nix/etc. For those you do want to be able to fetch private resources. I fixed this issue by overriding `fetchurl` with a built-in fetchurl for only these packages, but this is somewhat non-trivial. This is not something I'd like to recommend beginning Nix users. It hurts the UX and is hard to document.

A global netrc file would help quite a lot in this regard. It will work for private Nix imports, private cache as well as private src. A lot easier to grasp imo.
