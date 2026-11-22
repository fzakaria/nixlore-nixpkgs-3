From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neon-cli: init at 9.13.0
Date: Sun, 22 Nov 2026 13:07:25 +0000
Message-ID: <553137.rc4658225549@nixpkgs.nixlore.dev>
In-Reply-To: <553137.patch.404983d22bcc@nixpkgs.nixlore.dev>
References: <553137@nixpkgs.nixlore.dev> <553137.patch.404983d22bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553137#discussion_r4658225549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122130725._ccVhiEWdF3gsXSGOdmxZIflVf2ZawBBjTYB379Pexs@z>

> diff --git a/pkgs/by-name/ne/neon-cli/package.nix b/pkgs/by-name/ne/neon-cli/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  # exist on the npm registry but the published package.json still lists
> +  # them in devDependencies, which makes npm refuse to resolve the dep
> +  # tree. Strip any devDep whose version starts with "0.0." (the
> +  # cli's prod deps are unaffected: all 1.x, 2.x, or 3.x, etc.).
> +  # Use `node` instead of `jq` so the postPatch works in the
> +  # npmDeps derivation too (jq isn't in that derivation's PATH).
> +  postPatch = ''
> +    ${lib.getExe nodejs} -e "

nodejs should go to nativeBuildInputs instead
