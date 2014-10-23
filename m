From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add Dockerfile, which builds docker with nix package manager
Date: Thu, 23 Oct 2014 17:33:25 +0000
Message-ID: <4642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4642
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this Dockerfile, https://registry.hub.docker.com/u/offlinehacker/nixpkgs will automaticlly build docker image with nix package manager and nixpkgs(repo itself) on every push. To use this docker image: docker -t -i offlinehacker/nixpkgs. I advise nixos organization to create it's own account on docker registry and setup automated builds.

Example Dockefile that uses this image:

```
FROM offlinehacker/nixpkgs
RUN nix-env -iA nixpkgs.mongodb
RUN mkdir -p /var/db/mongodb
CMD mongod --dbpath /var/db/mongodb
```

PS: Docker is not a replacement for nixos, docker is process manager(which can also run whole nixos container), nixos is os, just to make this clear.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4642
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
