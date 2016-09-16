From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corebird: init at 1.3.1
Date: Fri, 16 Sep 2016 06:26:16 +0000
Message-ID: <18651.rc79112260@nixpkgs.nixlore.dev>
In-Reply-To: <18651.patch.4e3872692a33@nixpkgs.nixlore.dev>
References: <18651@nixpkgs.nixlore.dev> <18651.patch.4e3872692a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18651#discussion_r79112260
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/corebird/default.nix b/pkgs/applications/networking/corebird/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchurl, gtk3, json_glib, sqlite, libsoup, gettext, vala_0_32
> +, automake, autoconf, libtool, pkgconfig, gnome3, gst_all_1, wrapGAppsHook }:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.3.1";
> +  name = "corebird-${version}";
> +
> +  src = fetchurl {

You can use `fetchFromGitHub` here:

``` nix
fetchFromGitHub {
  owner = "baedert";
  repo = "corebird";
  rev = version;
  sha256 = "142iaa9q21l5k0i9zzh8drvhimzz7gin96w7kf5nkaxdwfwk5j6b";
}
```
