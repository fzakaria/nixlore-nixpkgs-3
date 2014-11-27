From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add eid-mw: authenticate & sign with Belgian eID identity cards
Date: Thu, 27 Nov 2014 12:43:03 +0000
Message-ID: <5125.c64785791@nixpkgs.nixlore.dev>
In-Reply-To: <5125@nixpkgs.nixlore.dev>
References: <5125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5125#issuecomment-64785791
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS Way would be to have a config setting to enable eid-mw and it would write configuration for all relevant things to use those libraries.

Right now there's not really a Nix-user story, the user is responsible for managing their own environment with nix-env and providing the necessary wrapping/configurations. [NixUP](https://github.com/nbp/nixpkgs-2/tree/nixup/nixup) is looking at that.

So in the mean time, option 3 where you provide a little script that sets up `~/.pki/nssdb/` would be perfect, thanks!
