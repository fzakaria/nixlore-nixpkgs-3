From: "assembledev" <assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tformula: init at 0.3.1
Date: Thu, 24 Dec 2026 16:27:16 +0000
Message-ID: <601770.rc5048234499@nixpkgs.nixlore.dev>
In-Reply-To: <601770.patch.17d0a45783d3@nixpkgs.nixlore.dev>
References: <601770@nixpkgs.nixlore.dev> <601770.patch.17d0a45783d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601770#discussion_r5048234499
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224162716.f99BFhStfA-V3ceQV00EDpVN0U44d0Z2SflJvvUpy-k@z>

> diff --git a/pkgs/by-name/tf/tformula/package.nix b/pkgs/by-name/tf/tformula/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    owner = "mikewang817";
> +    repo = "TFormula";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-LBIfARXLsL9HiulKVZmvsqOXE/0xAnbFuz8HxvCltMM=";
> +  };
> +
> +  __structuredAttrs = true;
> +  strickDeps = true;

Typo, also unnecessary because [buildNpmPackage already sets strictDeps = true](https://github.com/NixOS/nixpkgs/blob/652e3a0dd28fd07d52a2d7af6a330d2c93aaab31/pkgs/build-support/node/build-npm-package/default.nix#L109).
