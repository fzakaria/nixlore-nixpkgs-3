From: "trishume" <trishume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Fri, 27 Nov 2015 01:37:29 +0000
Message-ID: <11156.c160017041@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-160017041
X-GitHub-Login: trishume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see, so you could use a base container like a fancy apache java servlet whatever with monitoring and log forwarding and all sorts of stuff. Then you can build your java app with nix and layer that on top, then just use a shell script to connect your Java app built with Nix up to whatever servlet thingy comes with the container.

The key being that the Nix layer won't interact with anything in the base layer on its own, but base layer services can still run, and you can use a build script to connect up your nix build to things present in the base image.

It might be helpful to have an example use case in the docs. For the purpose of marketing how cool and useful this stuff is.
