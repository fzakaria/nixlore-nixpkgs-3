From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] use wrapper to set LUA_PATH variable to fix #3036
Date: Wed, 02 Jul 2014 21:38:47 +0000
Message-ID: <3137.c47840443@nixpkgs.nixlore.dev>
In-Reply-To: <3137@nixpkgs.nixlore.dev>
References: <3137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3137#issuecomment-47840443
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flosse: Welcome to Nix/NixOS! :-)

Can you try with `LUA_PATH="$(for profile in $NIX_PROFILES; do echo "$profile/lib/lua/5.1/?.lua;$profile/share/lua/5.1/?.lua"; done)"` and so on? And possibly test/fix the other lua versions we have? I guess version 5.2 is the most important version to test/fix, because it is typically the newest version of an expression that is copied and updated when a new version is out.
