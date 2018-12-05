From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leela-zero: init at 0.16
Date: Wed, 05 Dec 2018 20:03:13 +0000
Message-ID: <51562.rc239217785@nixpkgs.nixlore.dev>
In-Reply-To: <51562.rc239077393@nixpkgs.nixlore.dev>
References: <51562@nixpkgs.nixlore.dev> <51562.rc239077393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51562#discussion_r239217785
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/leela-zero/default.nix b/pkgs/games/leela-zero/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Go engine modeled after AlphaGo Zero";
> +    homepage    = https://github.com/gcp/leela-zero;
> +    license     = licenses.gpl3;
> +    maintainers = maintainers.averelld;

Use this:
```
nix-build --no-out-link /path/to/nixpkgs-repo -A leela-zero
```
A more general snippet to test a new package is:
```
nix-build --no-out-link -E '(import /path/to/nixpkgs-repo { config = {}; overlays = []; }).leela-zero'
```
This ignores your local config, so you always get the same package result as with Hydra (the Nix build server).
