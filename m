From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callHackage creates infinite recursion in package overrides
Date: Sat, 18 Aug 2018 22:13:29 +0000
Message-ID: <45307.c414089354@nixpkgs.nixlore.dev>
In-Reply-To: <45307@nixpkgs.nixlore.dev>
References: <45307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45307#issuecomment-414089354
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because `cabal2nix` depends on time. There is then a cycle `time -> cabal2nix -> time`
because we need `cabal2nix` to build time because of using `callHackage`. I recently ran into this when trying to override `hpack`.
