From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Wed, 09 Jan 2019 19:05:07 +0000
Message-ID: <53300.rc246502408@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc245072638@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc245072638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r246502408
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/mod.nix b/pkgs/games/openra/mod.nix
> @@ -0,0 +1,86 @@
> [...]
> +    make -C ${engine.src.name} version VERSION=${escapeShellArg engine.version}
> +  '';
> +
> +  makeFlags = "PREFIX=$(out)";
> +
> +  checkTarget = "test";
> +
> +  installPhase = ''

We expect functions like `buildPythonPackage`, which may override phases, to ensure hooks are still available, but not every individual derivation. It's also difficult to do; what if the derivation implements a `postInstall`, should it then, when explicitly passed in a `postInstall`, override it, or extend it?
