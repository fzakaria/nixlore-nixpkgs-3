From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Mon, 25 Feb 2019 09:37:41 +0000
Message-ID: <56227.c466942218@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-466942218
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anything, modules and overlays are the really slow solutions we have now (and `nixpkgs.config` currently doesn't support auto-checking against documented schema) — direct package argument overrides are faster than overlays, and checked `nixpkgs.config` is a reduction in ad-hoc-ness.

Sure, a significant not fully compatible change in the Nix language itself could yield a better solution — but it is only a long-term solution, not a medium-term one (it should take more than two NixOS release cycles just to roll out changes of that magnitude after they are released as optional functionality of Nix).
