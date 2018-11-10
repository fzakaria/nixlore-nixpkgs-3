From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: add fkill-cli
Date: Sat, 10 Nov 2018 03:23:06 +0000
Message-ID: <49308.c437554506@nixpkgs.nixlore.dev>
In-Reply-To: <49308@nixpkgs.nixlore.dev>
References: <49308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49308#issuecomment-437554506
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could not get nix-build -A nodePackages.fkill to run; it couldn't find the package.

As far as I can tell you only added a part of the changed `node-packages.nix`, right? Because at the bottom of the file you have `buildNodePackage` statements that actually define the package build and they appear to be missing.

I recommend to simply commit the full change (although this makes the patch fairly big, I know), but then you can be sure that you have a working package set of NodeJS packages. Otherwise it can't be guaranteed that all definitions are compatible with each other.
