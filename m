From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.opium: init at 0.17.1
Date: Sun, 07 Jul 2019 03:24:24 +0000
Message-ID: <62455.rc300848426@nixpkgs.nixlore.dev>
In-Reply-To: <62455.rc299401769@nixpkgs.nixlore.dev>
References: <62455@nixpkgs.nixlore.dev> <62455.rc299401769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62455#discussion_r300848426
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hmap/default.nix b/pkgs/development/ocaml-modules/hmap/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  inherit (topkg) buildPhase installPhase;
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ${topkg.run} build --tests true

Depends if you want buildPhase building both code and tests (not running tests), or just building code (and leaving the tests to be built in checkPhase). I see other OCaml packages doing what you suggest, so I'll follow that convention.
