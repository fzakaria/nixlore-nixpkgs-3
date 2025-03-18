From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Tue, 18 Mar 2025 10:50:54 +0000
Message-ID: <67576.rc2000748017@nixpkgs.nixlore.dev>
In-Reply-To: <67576.patch.328415ccd674@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev> <67576.patch.328415ccd674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#discussion_r2000748017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/wrapper.nix b/pkgs/applications/graphics/gimp/wrapper.nix
> @@ -13,8 +13,14 @@ let
> [...]
> +  extraArgs =
> +    map (x: x.wrapArgs or "") selectedPlugins
> +    ++ lib.optionals (gimp.majorVersion == "2.0") [
> +      ''--prefix GTK_PATH : "${gnome-themes-extra}/lib/gtk-2.0"''
> +    ];
> +  exeVersion =
> +    if gimp.majorVersion == "2.0" then lib.versions.majorMinor gimp.version else gimp.majorVersion;
> +  majorVersion = if gimp.majorVersion == "2.0" then "2" else "3";

```suggestion
  majorVersion = lib.versions.major gimp.version;
```
we can now also probably simplify the above line
