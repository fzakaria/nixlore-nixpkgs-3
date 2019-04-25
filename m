From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Thu, 25 Apr 2019 10:12:36 +0000
Message-ID: <60198.rc278485322@nixpkgs.nixlore.dev>
In-Reply-To: <60198.patch.06fad89bd606@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.patch.06fad89bd606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r278485322
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/gtk-doc/default.nix b/pkgs/development/tools/documentation/gtk-doc/default.nix
> @@ -38,6 +38,9 @@ stdenv.mkDerivation rec {
>    passthru = {
>      # Consumers are expected to copy the m4 files to their source tree, let them reuse the patch
>      respect_xml_catalog_files_var_patch = ./respect-xml-catalog-files-var.patch;
> +    updateScript = gnome3.updateScript {
> +      packageName = pname;

```suggestion
      packageName = pname;
      versionPolicy = "none";
```
