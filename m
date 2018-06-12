From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add some more related packages
Date: Tue, 12 Jun 2018 13:03:58 +0000
Message-ID: <41764.c396581575@nixpkgs.nixlore.dev>
In-Reply-To: <41764@nixpkgs.nixlore.dev>
References: <41764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41764#issuecomment-396581575
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These things are packages. Normally `relatedPackages` would print package names as "pkgs.xf86videonouveau". Drivers specified in the option in question have to be specified without this "xf86video" prefix. Xserver module will then look for specified drivers by doing various things, including adding that prefix to the name and checking if such package exists.

So the intent of this display is to show the name of the actual package, but also highlight the part of the name you should use when using it in the option in question.

If you find it confusing, let's change it to something different.

Does "nouveau (pkgs.xorg.xf86videonouveau) (xf86-video-nouveau-1.0.15)" format look better?

Or maybe I just explain this in the description?
