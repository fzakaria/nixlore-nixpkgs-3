From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init meshio at 4.0.12 and init pygmsh at 6.1.1
Date: Sat, 23 May 2020 17:48:32 +0000
Message-ID: <86518.c633104694@nixpkgs.nixlore.dev>
In-Reply-To: <86518@nixpkgs.nixlore.dev>
References: <86518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86518#issuecomment-633104694
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ that the non python deps of the packages you put in `propagatedBuildInputs` don't make their way to the `$PATH` of your nix-shell, if that's what you mean by "runtime dependency" - I noticed you didn't add `gmsh` to that nix-shell's `propagatedBuildInputs`.
