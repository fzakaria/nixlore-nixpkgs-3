From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.updateScript: Add freeze functionality
Date: Fri, 24 Apr 2020 23:03:13 +0000
Message-ID: <85968.rc414909366@nixpkgs.nixlore.dev>
In-Reply-To: <85968.patch.974f11cb2972@nixpkgs.nixlore.dev>
References: <85968@nixpkgs.nixlore.dev> <85968.patch.974f11cb2972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85968#discussion_r414909366
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/update.nix b/pkgs/desktops/gnome-3/update.nix
> @@ -1,16 +1,24 @@
> [...]
> +{ packageName, attrPath ? packageName, versionPolicy ? "odd-unstable", freeze ? true }:
>  
>  let
>    python = python3.withPackages (p: [ p.requests ]);
> +  upperBoundFlag =
> +    let
> +      package = lib.getAttrFromPath (lib.splitString "." attrPath) pkgs;
> +      minorVersion = lib.versions.minor package.version;

If I ran update.nix just on `gnome3` attribute I got
```
error: attribute 'version' missing
```

I guess it's possible some packages may not have a `version` attribute?
Maybe use `builtins.parseDrvName` to get `version` from `name`?
