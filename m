From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] nixos/lsb.nix: init
Date: Thu, 30 Jan 2020 15:58:34 +0000
Message-ID: <78798.c580321110@nixpkgs.nixlore.dev>
In-Reply-To: <78798@nixpkgs.nixlore.dev>
References: <78798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78798#issuecomment-580321110
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little bit surprised by how strong the objection is. It's opt-in and undoing it is only a simple `unset LD_LIBRARY_PATH` away. The difference between setting LD_LIBRARY_PATH and PATH is no different - they both introduce runtime impurities and allow what works on one machine to not work on another. If you really don't like this, you should also really not like all of the commands that NixOS provides in PATH by default (with no option for removal even!). At least with this module it is pretty standardized what you get and binary distributors can actually predictably get things working. PATH ends up being a mess of random binaries.

I definitely get the objection though, and at least agree that it shouldn't go in NixOS. I think it does makes sense to maintain this out of tree, which is actually pretty easy. `enableDesktop` probably should be rethought though, and maybe removed altogether. It was the minimum necessary libraries for me to get Electron + Dwarf Fortress working, but ended up being a huge number of packages, some of which really should be distributed with those libraries.
