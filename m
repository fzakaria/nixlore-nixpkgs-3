From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init meshio at 4.0.12 and init pygmsh at 6.1.1
Date: Sat, 23 May 2020 17:30:24 +0000
Message-ID: <86518.c633101420@nixpkgs.nixlore.dev>
In-Reply-To: <86518@nixpkgs.nixlore.dev>
References: <86518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86518#issuecomment-633101420
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cloned the pygmsh repository in a directory next to `nixpkgs`, and ran that `nix-shell` command from there. From my understanding that first command should make available a python environment with `pygmsh` and `pytest`, whereas the second also includes `gmsh` alongside python. `gmsh` is a runtime dependency of `pygmsh`, and needs to exist on the system for `pygmsh` to work. As I understand it, the first command failed to satisfy the runtime dependency, which implies that `propagatedBuildInputs` isn't enough. I could be misunderstanding the `nix-shell` though.
