From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki: 1.29.1 -> 1.31.1
Date: Mon, 03 Dec 2018 21:25:29 +0000
Message-ID: <51475.c443876005@nixpkgs.nixlore.dev>
In-Reply-To: <51475@nixpkgs.nixlore.dev>
References: <51475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51475#issuecomment-443876005
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this.
One remarks though: this module is doing things wrong, somewhat.
`mediawiki` should be a derivation (ie package) living under pkgs, and the service module should rely on this package. At least that's how the majority of service modules are written.
(plus it would allow someone on non-nixos or with a different setup to still install mediawiki through nix without automatically setting it up as a service)
