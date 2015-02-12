From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better documentation for python.buildEnv / virtualenv
Date: Thu, 12 Feb 2015 10:22:04 +0000
Message-ID: <5623.c74048047@nixpkgs.nixlore.dev>
In-Reply-To: <5623@nixpkgs.nixlore.dev>
References: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-74048047
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can create gcroots for each dependency using the following command:
```
$ nix-shell ... --indirect --add-root <name>
```
This will create one symlink for each dependency, named `<name>-<n>`, where `<n>` is a number.

Because of this, it's best to put those in a separate directory. The command I use for haskell is similar to this:
```
$ mkdir .gcroots
$ nix-shell . --indirect --add-root .gcroots/dep
```
That command creates `.gcroots/dep-1`, etc, one symlink for each dependency which keeps that dep alive.
