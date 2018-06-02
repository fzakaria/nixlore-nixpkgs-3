From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Sat, 02 Jun 2018 21:00:14 +0000
Message-ID: <41147.c394116773@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-394116773
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aren’t there other benefits besides private files? For instance:

- progress updating integration with Nix 2.0
- simplify bootstrapping of Nixpkgs (no more fetchurlBoot)
- configure once, work everywhere with Nix’s netrc. Users behind corporate firewalls may need some special options and needing to change both nix.conf and NIX_CURL_FLAGS to get this to work. That’s a little unintuitive unless you know how Nixpkgs internals work w.r.t. Nix.
