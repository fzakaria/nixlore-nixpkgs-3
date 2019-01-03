From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Thu, 03 Jan 2019 17:15:29 +0000
Message-ID: <53300.rc245070174@nixpkgs.nixlore.dev>
In-Reply-To: <53300@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r245070174
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/builds.nix b/pkgs/games/openra/builds.nix
> @@ -0,0 +1,34 @@
> [...]
> +    let builder = name: pkgs.callPackage ./engine.nix (common // {
> +      engine = engine // { inherit name installExperimental; };
> +    }); in if name == null then builder else builder name;
> +
> +  buildOpenRAMod = { name ? null, version, title, description, homepage, src, engine }@mod: ({ version, mods ? [], src }@engine:
> +    let builder = name: pkgs.callPackage ./mod.nix (common // {
> +      mod = mod // { inherit name; };
> +      engine = engine // { inherit mods; };

Seems like here you override `engine.mods` with `engine.mods`
