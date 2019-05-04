From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Sat, 04 May 2019 14:52:03 +0000
Message-ID: <60198.rc280984307@nixpkgs.nixlore.dev>
In-Reply-To: <60198.patch.06fad89bd606@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.patch.06fad89bd606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r280984307
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/gnome-doc-utils/default.nix b/pkgs/development/tools/documentation/gnome-doc-utils/default.nix
> @@ -20,4 +22,17 @@ python2Packages.buildPythonApplication {
> [...]
> +  passthru = {
> +    updateScript = gnome3.updateScript {
> +      packageName = pname;
> +    };
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Collection of documentation utilities for the Gnome project";

```suggestion
    description = "Collection of documentation utilities for the GNOME project";
```
