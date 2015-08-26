From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtcreator: refactor for using qt54; qt4SDK, qt5SDK: commented
Date: Wed, 26 Aug 2015 16:01:05 +0000
Message-ID: <9343.c135079509@nixpkgs.nixlore.dev>
In-Reply-To: <9343@nixpkgs.nixlore.dev>
References: <9343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9343#issuecomment-135079509
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update 2: Ah, I see, I need to specify it at buildInputs. But that module isn't needed for build, just at runtime. Can/should we separate build- and run-time dependencies?
> 
> Update 3: Add to buildInputs of Quick Controls didn't help. Why there is also qttools, qtsvg, qtwebkit (!!!), qtlocation, qtmultimedia, qtsensors? We need only qtbase + qtscript + qtdeclarative for build and qtdeclarative + qtquickcontrols for runtime. Something is definitely broken.
> There are two ways: or we are set all qt submodules into env vars, or we set only that submodules, which we are setting in .nix file (for example, in buildInputs).
> Current situation does not fit into any of above ways.
> 
> Uptade 4: Anyway, we need there only those modules, which we are set in the .nix of package.
> The question is only: Should we split runtime and buildtime dependencies?

@akaWolf Nix has only build dependencies; there is no way to have separate run-time dependencies. There are extra packages that you didn't specify manually because any Qt package in `buildInputs` may have plugins or QML imports of its own that it needs at run-time. It is difficult to tell what different libraries may use internally. Even if these plugins aren't used by this program, it does no harm to include them, since they were already build dependencies.
