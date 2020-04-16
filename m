From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: copy config file in 'prePatch' instead of 'preBuild'
Date: Thu, 16 Apr 2020 06:37:58 +0000
Message-ID: <85055.c614445086@nixpkgs.nixlore.dev>
In-Reply-To: <85055@nixpkgs.nixlore.dev>
References: <85055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85055#issuecomment-614445086
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andsild I'm confused why though, the ordering of phases "The patch phase runs after the build phase." isn't true for genericBuild. https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1261 `patchPhase` -> `configurePhase` -> `buildPhase`
