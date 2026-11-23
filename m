From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Mon, 23 Nov 2026 15:19:21 +0000
Message-ID: <587941.rc4667800299@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4667800299
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123151921.zUvYVJJccfOzr6TlnQQFbOGwQ5s2qPIWSyBQoVKxgZk@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,207 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildNpmPackage,
> +  nodejs_26,
> +  nodejs-slim_26,
> +  fetchNpmDeps,
> +  npmHooks,

`npmHooks` is no longer used after switching to `buildNpmPackage`. Also, since `MusicBridge` targets Node 22 and works fine with the default `nodejs` (`24.x`), let's drop the `nodejs_26` pin and use `nodejs` / `nodejs-slim` instead.
