From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Harden stdenv in two misc ways
Date: Fri, 07 Jul 2017 16:27:12 +0000
Message-ID: <27215.c313729374@nixpkgs.nixlore.dev>
In-Reply-To: <27215@nixpkgs.nixlore.dev>
References: <27215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27215#issuecomment-313729374
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xABAB In that other PR I link, I need to use this a few more times. I could work around them all with eval, but numerous such fallbacks are annoying to maintain.

Also, I recall you were also interested in Nix/nixpkgs eventually supporting store paths with special characters? The `eval` fallbacks are usually broken with respect to that, but these aren't.

I think that given all that, asking MacOS users to `nix-env -A nixpkgs.bash` *if* they wish to use `nix-shell` is pretty lightweight.
