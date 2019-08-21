From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump libosinfo packages
Date: Wed, 21 Aug 2019 12:11:21 +0000
Message-ID: <67147.rc316149228@nixpkgs.nixlore.dev>
In-Reply-To: <67147.patch.038fbf017830@nixpkgs.nixlore.dev>
References: <67147@nixpkgs.nixlore.dev> <67147.patch.038fbf017830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67147#discussion_r316149228
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libosinfo/default.nix b/pkgs/development/libraries/libosinfo/default.nix
> @@ -19,21 +19,6 @@ stdenv.mkDerivation rec {
>    buildInputs = [ glib libsoup libxml2 libxslt ];
>    checkInputs = [ check curl perl ];
>  
> -  patches = [
> -    ./osinfo-db-data-dir.patch

You accidentally removed our patch for fixing paths.

Could you change it to 

```nix
(substituteAll {
  src = ./osinfo-db-data-dir.patch;
  OSINFO_DB_DATA_DIR = "${osinfo-db}/share";
})
```

so we could drop the `postPatch` section?
