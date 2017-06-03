From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Overlays
Date: Sat, 03 Jun 2017 10:16:42 +0000
Message-ID: <26321.rc119983975@nixpkgs.nixlore.dev>
In-Reply-To: <26321.rc119904755@nixpkgs.nixlore.dev>
References: <26321@nixpkgs.nixlore.dev> <26321.rc119904755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26321#discussion_r119983975
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -96,4 +96,68 @@ overridden and/or new packages.</para>
> [...]
> +  newpkgs = import pkgs.path { overlays = [ (pkgsself: pkgssuper: {
> +    nixcloud-backend  = pkgs.callPackage nc-backend { inherit newpkgs; };
> +    nixcloud-frontend = pkgs.callPackage "${nc-frontend}/release.nix" {
> +      inherit nixcloud-editor;
> +    };
> +  } ) ]; };
> +in newpkgs
> +</programlisting>

This snippet is not the recommended way to make overlays, because it is not modular.  Also it is incorrect because it mention `nixpkgs` as one input.  Your overlay should probably look like that instead:
```nix
self: super:

let
  path = if builtins.pathExists <nixcloud> then <nixcloud> else ../.;
in  

{
  nixcloud-backend  = super.callPackage (super.lib.cleanSource "${path}/nixcloud-backend") { };
  nixcloud-frontend = super.callPackage "${path}/nixcloud-frontend/release.nix" {
    nixcloud-editor = super.lib.cleanSource "${path}/nixcloud-editor";
  };
}
```
And be installed in the `~/.config/nixpkgs/overlays` directory with a symbolic link, such that the `path` resolution can use a relative path.
