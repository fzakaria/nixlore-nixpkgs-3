From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Fri, 18 Dec 2026 16:03:22 +0000
Message-ID: <432526.rc4979888349@nixpkgs.nixlore.dev>
In-Reply-To: <432526.rc4948934043@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.rc4948934043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r4979888349
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/setup-hook.sh b/pkgs/by-name/gz/gz-tools/setup-hook.sh
> @@ -0,0 +1,9 @@
> [...]
> +
> +_addGzConfigPath() {
> +  if [ -d "$1/share/gz" ]; then
> +    addToSearchPath GZ_CONFIG_PATH "$1/share/gz"
> +  fi
> +}
> +
> +addEnvHooks "$targetOffset" _addGzConfigPath

Here is e.g. how cmake does it

https://github.com/NixOS/nixpkgs/blob/f1193203e18cbf69f67a713881790cab46b12147/pkgs/by-name/cm/cmake/setup-hook.sh#L131-L167
