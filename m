From: "b123400" <b123400@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghost: init at 0.11.9
Date: Fri, 09 Jun 2017 03:30:15 +0000
Message-ID: <24936.c307286110@nixpkgs.nixlore.dev>
In-Reply-To: <24936@nixpkgs.nixlore.dev>
References: <24936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24936#issuecomment-307286110
X-GitHub-Login: b123400
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, sorry for the late follow up, have been busy for a while... After some trial and error, I think using `node-packages.json` might not be very suitable and decided to revert to the original approach. The reasons are:

- The existing build system of `ghost` is impure, for example it depends on codes from [other](https://github.com/TryGhost/Casper) [repositories](https://github.com/TryGhost/Ghost-Admin) has to be pulled as a submodule without tagging. To workaround this, patch of the build script is needed, which makes it more difficult to maintain.
- node2nix (which `node-packages.json` is depending on) is not enough to setup dependencies, the npm package "knex" looks for optional dependencies such as `mysql` and `pq` in runtime, and users are expected to install them manually. That does not work in the nix workflow because the dependency graph is generated.
- A pre-build zip file already exists, why not just use it, for its simplicity?
- I agree that this PR is big and hard to read every line, but using `node-packages.json` or `bower2nix` would also create a big diff, they won't make things better. If it helps, I can write a readme on how is the file generated.
