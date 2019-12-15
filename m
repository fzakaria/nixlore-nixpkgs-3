From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Sun, 15 Dec 2019 14:50:33 +0000
Message-ID: <75031.rc357983866@nixpkgs.nixlore.dev>
In-Reply-To: <75031.patch.eec83d41e3e7@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev> <75031.patch.eec83d41e3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#discussion_r357983866
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -358,25 +358,40 @@ rec {
> [...]
>      # A submodule (like typed attribute set). See NixOS manual.
> -    submodule = opts:
> +    submodule = modules: fullSubmodule {
> +      configDefault = true;
> +      modules = toList modules;
> +    };
> +
> +    fullSubmodule =

What about `submoduleWith`, to follow the "pattern" of `cleanSourceWith`?
