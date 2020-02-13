From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Thu, 13 Feb 2020 18:48:06 +0000
Message-ID: <80037.rc379050809@nixpkgs.nixlore.dev>
In-Reply-To: <80037.patch.57b5fb15f6a0@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev> <80037.patch.57b5fb15f6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#discussion_r379050809
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/composer/default.nix b/pkgs/build-support/composer/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, composerSha256 ? "unset"
> +, composerPatches ? []
> +, ...
> +} @ args:
> +
> +let
> +  composerDeps = fetchComposer {
> +    inherit name src srcs;

I do not like inheriting just a subset of args. Just today I had issues with `buildGoModule` not responding to `postPatch` for the `deps` derivation.
