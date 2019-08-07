From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CadQuery, CQ-editor and cqparts
Date: Wed, 07 Aug 2019 11:11:45 +0000
Message-ID: <65830.c519051774@nixpkgs.nixlore.dev>
In-Reply-To: <65830@nixpkgs.nixlore.dev>
References: <65830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65830#issuecomment-519051774
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @gebner. I had already tried conforming with the `libsForQt5.callPackage ...` and `mkDerivationWith python3Packages.buildPythonApplication` style [described in the manual](https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt) and it didn't change the error. ([my cq-editor/default.nix](https://github.com/marcus7070/nixpkgs/blob/cadquery-and-friends-init-dirty/pkgs/applications/graphics/cq-editor/default.nix))

But rereading #65399 and following the trail of breadcrumbs led me to [this comment](https://github.com/NixOS/nixpkgs/issues/65623#issuecomment-517987934). 

So if I run `nix-shell -I nixpkgs=/home/marcus/tempbuild/nixpkgs -p cq-editor` it gives the error in my previous comment, if I run `nix-shell -I nixpkgs=/home/marcus/tempbuild/nixpkgs -p qt5Full -p cq-editor` it works. 

I'm finished for the day now, but that's a good starting point for my next run at it.
