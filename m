From: "trishume" <trishume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Thu, 26 Nov 2015 22:54:30 +0000
Message-ID: <11156.c160001865@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-160001865
X-GitHub-Login: trishume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs are awesome!

A couple questions I have that I couldn't answer from the docs:
- If I use Nix to build a 3GB image and then 3 independent 10mb layers on top of that image, will it use more like 3GB + 3x10mb or 4x3GB + 3x10mb. I.E is the base image copied in the nix store when you add a layer to it?
- Is there any reason I would want to layer on top of a Docker Pull or is it more for whole containers. If I take a debian image and then add Python from Nix as a layer, won't none of the Debian stuff get used since the Nix Python will include and use its dependency closure? I definitely see the utility for things like pre-built redis containers though.

These questions may well be answered, but I might not have read hard enough.
