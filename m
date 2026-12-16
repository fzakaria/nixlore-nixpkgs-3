From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Wed, 16 Dec 2026 16:00:12 +0000
Message-ID: <432526.rc4948934043@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.e2901d25308e@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.e2901d25308e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r4948934043
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216160012.XNA2gKOVzj7kVHsQWlCjebKJPF7QchTlpL2mvRP5qbs@z>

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

Consider modifying gz-tools's setup hook to itself detect the added dependencies and add to GZ_CONFIG_PATH. That's the way setup hooks are supposed to be done (adding a setup hook to all packages is AFACT not a pattern used anywhere else).
