From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: no pulseaudio by default
Date: Fri, 16 Feb 2018 16:39:27 +0000
Message-ID: <35041.c366288273@nixpkgs.nixlore.dev>
In-Reply-To: <35041@nixpkgs.nixlore.dev>
References: <35041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35041#issuecomment-366288273
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the higher-tier SLNOS branch does exactly this (SLNOS is separated into tiers, from very NixOS-like experience where most of hydra cache still helps, to the very suckless system where you have to rebuild everything yourself).

To be honest, in the current state of things I wouldn't merge this PR to NixOS myself (I made it to make a point that it is that easy to get 90% there with only trivial changes). What I would do is I would still disable libpulseaudio for all the leaf packages, but leave it enabled by default for libraries like libao and ffmpeg. This seems like a okay middle ground suitable for NixOS to me. We can discuss the finer points of this if anyone cares.
