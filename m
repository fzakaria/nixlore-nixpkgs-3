From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Sat, 13 Jun 2026 12:41:24 +0000
Message-ID: <528046.rc3407966134@nixpkgs.nixlore.dev>
In-Reply-To: <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev> <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#discussion_r3407966134
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613124124.3oCZ_0uRTE8eWeHCPAxf-zCiHxM79QdiIqcgjg0_mao@z>

> diff --git a/pkgs/by-name/gi/git-surgeon/package.nix b/pkgs/by-name/gi/git-surgeon/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  postCheck = ''
> +    export GIT_CONFIG_GLOBAL=$(mktemp)
> +    git config --global init.defaultBranch main
> +    mkdir -p target/debug
> +    ln -s "$(pwd)/target/${stdenv.hostPlatform.rust.rustcTarget}/release/git-surgeon" target/debug/git-surgeon
> +    pytest tests/ -x
> +  '';
> +

Could set `passthru.updateScript = nix-update-script = { };` for more straightforward updating thru r-ryantm
