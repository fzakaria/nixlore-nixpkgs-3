From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Tue, 13 Dec 2022 01:44:47 +0000
Message-ID: <50209.c1347629999@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-1347629999
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the Python end, I tried `poetry2nix` again, since [nix-community/poetry2nix#627](https://github.com/nix-community/poetry2nix/issues/627) has been closed. Had to do [python-poetry/poetry#1917 (comment)](https://github.com/python-poetry/poetry/issues/1917#issuecomment-1251667047) to generate the lock file. Encountered [this problem](https://github.com/nix-community/poetry2nix/issues/784) because I set `preferWheels = true`. I don't know how to apply the work arround in [nix-community/poetry2nix#784 (comment)](https://github.com/nix-community/poetry2nix/issues/784#issuecomment-1308586385).

I tried again and met my end at https://github.com/nix-community/poetry2nix/issues/878 ; I know how to apply the workaround but cannot reach your steps.

I am working on converting the Zulip project to vanilla NPM to reuse `buildNpmPackage`, having some difficulties with native addons packages requiring Python 3 at the moment, but I think I am a lot closer.

If the Zulip frontend is using this function, it can be included in upstream IMHO (otherwise lockfile would be too much.)
For Zulip backend, I suppose we can do a similar thing.

Okay, great: can run `./tools/webpack` (failing due to missing generated contents related to Python).

Now, only left to package Python stuff so I can intertwine everything. :)

See https://github.com/RaitoBezarius/zulip/commit/b158254e790b4979c9fc12f06fec76f237a2d0d6 for my current work, cc @andersk
