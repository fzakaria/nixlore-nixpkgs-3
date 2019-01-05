From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-universal-prefetch: init at 0.2.0
Date: Sat, 05 Jan 2019 19:25:54 +0000
Message-ID: <53436.c451683748@nixpkgs.nixlore.dev>
In-Reply-To: <53436@nixpkgs.nixlore.dev>
References: <53436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53436#issuecomment-451683748
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks neat!  Another use-case you may not have considered, besides re-verifying TOFU hashes: when nix already has the `src` in the store it doesn't need to hit the internet.  Some users may be running nix daemons on machines that don't have internet access for security/isolation/auditing purposes, which means users need to setup a network proxy and semi-manually prefetch external sources when upgrading; having a general tool to handle all the various ways of prefetching is :+1:
