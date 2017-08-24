From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bootstrap a nix store in a docker image
Date: Thu, 24 Aug 2017 13:56:38 +0000
Message-ID: <28535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28535
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to use nix in a docker container built with `pkgs.dockerTools.buildImage` but there is currently no nix database in this container.

Currently, at image build time, the user can specified contents (nix store paths) which are rsync into the layer. At container runtime, the `/nix/store` contains expected files, but `/nix/var` doesn't exist.
This works pretty well, expects if the user wants to use nix and have a correct store in the container. In this case, I think we would have to initialize a container nix database.

I'm trying to boostrap the nix store but I'm not able to find a way to fill the nix database. I've tryied a bit with `nix-store --dump-db` but it dumps the whole database while I only need a subset of it.
I also try to put the nix store in a different place (not in `/nix/store`) but this leads to others problems (no cache, no relocation...).

Is there a example of the boostraping of a prefiled nix store?
How could I initialize a nix database by selecting a subset of an existing nix store?
Do you have other ideas to use nix in a Docker container?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28535
