From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lsb_release useless on NixOS
Date: Thu, 23 Feb 2017 23:16:03 +0000
Message-ID: <22729.c282153110@nixpkgs.nixlore.dev>
In-Reply-To: <22729@nixpkgs.nixlore.dev>
References: <22729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22729#issuecomment-282153110
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Note that nix packages have to break LSB, by design

@vcunat thanks for clarifying. it's not about beeing LSB compliant, just about having the `lsb_release` program so people that wants to know on what system they are get that information, in a convenient way. i think using the official script and throwing the information in a textfile would be the easiest option to achieve this. but maybe we should avoid any "lsb" in NixOS...

>The advantage of writing our own version would be that we could introduce an additional "--hash|--revision" option which would make if compatible with nixos-version. And since nixos-version already exists as a Bash script inside the nixpkgs repo we could simply rewrite/extend it accordingly.

@primeos thats a point, so why not if you would like to do that.

>Especially deleting nixos-version would require a post to nix-dev and a note in the release notes. This could potentially break a lot of custom scripts which is why I'd try to avoid that. And we would have to properly replace all references (manual, modules, tests, the issue template, ... - git grep nixos-version).

sure. when we have this issue done, we could propose marking `nixos-version` as deprecated in release notes etc and delete every reference. then delete the actual command in the next release (17.09)
