From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix #65564
Date: Tue, 03 Sep 2019 02:19:22 +0000
Message-ID: <67968.rc320070640@nixpkgs.nixlore.dev>
In-Reply-To: <67968.patch.b52dfd300709@nixpkgs.nixlore.dev>
References: <67968@nixpkgs.nixlore.dev> <67968.patch.b52dfd300709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67968#discussion_r320070640
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -37,7 +37,7 @@ in stdenv.mkDerivation {
>    nativeBuildInputs = [ pkgconfig which docbook_xsl docbook_xml_dtd_43 patchelfUnstable ]
>      ++ optional (!headless) wrapQtAppsHook;
>  
> -  # Wrap manually because we just need to wrap one executable
> +  # Wrap manually because we just need to wrap one or two executables.

```suggestion
  # Wrap manually because we have limit which executables are wrapped.
```
