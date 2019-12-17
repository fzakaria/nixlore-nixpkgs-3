From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Tue, 17 Dec 2019 14:22:40 +0000
Message-ID: <75031.rc358817579@nixpkgs.nixlore.dev>
In-Reply-To: <75031.rc357984005@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev> <75031.rc357984005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#discussion_r358817579
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -358,25 +358,40 @@ rec {
> [...]
> -    submodule = opts:
> +    submodule = modules: fullSubmodule {
> +      configDefault = true;
> +      modules = toList modules;
> +    };
> +
> +    fullSubmodule =
> +      { configDefault ? false

It's really only there such that the normal `types.submodule` can use it
