From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Deprecate packageOverrides
Date: Sun, 15 Jul 2018 14:24:21 +0000
Message-ID: <43560.rc202544641@nixpkgs.nixlore.dev>
In-Reply-To: <43560.patch.20c51a2fd7ee@nixpkgs.nixlore.dev>
References: <43560@nixpkgs.nixlore.dev> <43560.patch.20c51a2fd7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43560#discussion_r202544641
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -233,18 +233,17 @@ $ nix-env -f '&lt;nixpkgs&gt;' -qaP -A eclipses --description
> [...]
>     Platform with the popular Eclipse Color Theme plugin and also allow Eclipse
> -   to use more RAM. You could then add
> +   to use more RAM. You could then add an overlay like
>  <screen>
> -packageOverrides = pkgs: {
> -  myEclipse = with pkgs.eclipses; eclipseWithPlugins {
> +self: super: {
> +  myEclipse = with self.eclipses; eclipseWithPlugins {

nit: `super.eclispeWithPlugins`.
