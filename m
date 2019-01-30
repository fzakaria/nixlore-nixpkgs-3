From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: add withPackages function
Date: Wed, 30 Jan 2019 12:31:34 +0000
Message-ID: <54460.c458927217@nixpkgs.nixlore.dev>
In-Reply-To: <54460@nixpkgs.nixlore.dev>
References: <54460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54460#issuecomment-458927217
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I understand correctly that you expect this version of interpreter packages to stick for a while?

Apart from merging the lua5.1/5.2/5.3 interpreters into one - which is low priority for me - my next steps would be:
1/ to make some packages  (neovim/mpv/awesome mostly) depend on withPackages.
2/ Introduce buildLuarocksPackage and the "generated" packages ecosystem. I had first intended to completely replace the current infrastructure but in  https://github.com/NixOS/nixpkgs/pull/33903, I was advised to deploy my changes under a different name to ease upstreaming.

In terms of building, I will need to reintroduce a luaWrap (needed by some programs) but having the withPackages already available in nixos-unstable makes developement easier (and upgrade of some packages possible) so I am looking forward to this being merged.
