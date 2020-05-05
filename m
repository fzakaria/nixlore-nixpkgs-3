From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird graphical glitches
Date: Tue, 05 May 2020 10:21:17 +0000
Message-ID: <86212.c623972948@nixpkgs.nixlore.dev>
In-Reply-To: <86212@nixpkgs.nixlore.dev>
References: <86212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86212#issuecomment-623972948
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I had a similar problem with any videogame that use opengl (but not with firefox). I downgraded the mesa driver ( with

    oldNixPkgs = import (fetchzip {
      name = "old-nixpkg";
      url = "https://github.com/NixOS/nixpkgs/archive/3f3ead76fdb741a0dd71a694a7b24efa024848d8.tar.gz";
      sha256 = "0a7k0d70bf88lvfxa8lvr6xiammqxbmvaf9rilf5bg3pd2ccad8r";
    }) {};

and

`package = oldNixPkgs.mesa.drivers;`

This fixed both strange texture in xonotic, and the fact that the driver wasn't able to use antialising, preventing azimuth from starting. I made a post some time before in the discourse:

https://discourse.nixos.org/t/some-app-cant-start-with-couldnt-find-matching-glx-visual/6508/4
