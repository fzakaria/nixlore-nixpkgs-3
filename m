From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override glibc with a patch for a specific package?
Date: Tue, 13 Nov 2018 22:15:54 +0000
Message-ID: <50329.c438459145@nixpkgs.nixlore.dev>
In-Reply-To: <50329@nixpkgs.nixlore.dev>
References: <50329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50329#issuecomment-438459145
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you will need to do it by overriding stdenv. You should be able to do this with stdenvOverrides:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/stage.nix#L99-L103

But it will be a mass rebuild causing because GCC needs glibc. With my PR here:

https://github.com/NixOS/nixpkgs/pull/48803

You should be able to do what you are asking without a mass rebuild using ```crossOverlays```. 😄
