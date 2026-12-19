From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: 0.2.0 -> 0.2.0-unstable-2025-07-22
Date: Sat, 19 Dec 2026 14:21:07 +0000
Message-ID: <604323.rc4988269889@nixpkgs.nixlore.dev>
In-Reply-To: <604323.rc4982364824@nixpkgs.nixlore.dev>
References: <604323@nixpkgs.nixlore.dev> <604323.rc4982364824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604323#discussion_r4988269889
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bold/package.nix b/pkgs/by-name/bo/bold/package.nix
> @@ -3,42 +3,55 @@
> [...]
>    src = fetchFromCodeberg {
>      owner = "kubkon";
>      repo = "bold";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-9qq0RIeplv/Y/6ilr6Nv+DAT8xx3e2SoDugCckxXw+M=";
> +    rev = "ec7fd579c1c92a49cd1bd94da9081e9b8b24e2f4";
> +    hash = "sha256-PJtWK2xHdrVHcW/KFlDIu+7SMNLee1cx8XoVg9TmQzo=";
> +    postFetch = ''

I usually prefer doing `patches` and/or `postPatch` as well but I didn't do it because of the patched dependencies affecting the generated zon2nix output. Switched to `zig.fetchDeps` and added `patchPhase` to it.
