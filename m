From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Tue, 18 Feb 2020 15:41:48 +0000
Message-ID: <80037.rc380754473@nixpkgs.nixlore.dev>
In-Reply-To: <80037.rc379050809@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev> <80037.rc379050809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#discussion_r380754473
X-GitHub-Login: davidtwco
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

I've added a `composerAttrs` argument that can be used to pass arbitrary attributes to the `fetchComposer` derivation.
