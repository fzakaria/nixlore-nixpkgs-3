From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: wrap bindgen to find header files in a nix-shell
Date: Sun, 19 Aug 2018 19:26:40 +0000
Message-ID: <45330.c414149895@nixpkgs.nixlore.dev>
In-Reply-To: <45330@nixpkgs.nixlore.dev>
References: <45330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45330#issuecomment-414149895
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, the injected arguments to clang should be added immediately after the `--` if one was present in the user's arguments, so as not to inadvertently silently clobber anything. I'm also not sure it's correct to be parsing for `-x c++` both before and after the `--`. Stable bindgen seems to be broken right now (libclang.so no longer exists, apparently?) so I haven't double-checked, but I assume there's only one place where that's supposed to appear.
