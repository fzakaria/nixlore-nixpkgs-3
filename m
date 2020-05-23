From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init meshio at 4.0.12 and init pygmsh at 6.1.1
Date: Sat, 23 May 2020 10:51:25 +0000
Message-ID: <86518.c633025954@nixpkgs.nixlore.dev>
In-Reply-To: <86518@nixpkgs.nixlore.dev>
References: <86518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86518#issuecomment-633025954
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> passes all tests. How do I include this as a runtime dependency?

@prusnak I didn't manage to figure out what did you try to accomplish with that `nix-shell` command. The question I think you _should_ ask yourself is whether the python module you are packaging is usable to other python modules. Are trying to enable tests to the `pygmsh` module while `gmsh` is a runtime dependency of it? I think this should work when `gmsh` is in the `propagatedBuildInputs`.
