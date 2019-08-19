From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus-engines.table: fix after update of settings infrastructure
Date: Mon, 19 Aug 2019 18:07:21 +0000
Message-ID: <61978.rc315341442@nixpkgs.nixlore.dev>
In-Reply-To: <61978.patch.8f9327501905@nixpkgs.nixlore.dev>
References: <61978@nixpkgs.nixlore.dev> <61978.patch.8f9327501905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61978#discussion_r315341442
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchFromGitHub
>  , autoreconfHook, docbook2x, pkgconfig
>  , gtk3, dconf, gobject-introspection
> -, ibus, python3 }:
> +, ibus, python3, wrapGAppsHook }:
>  
>  stdenv.mkDerivation rec {
>    name = "ibus-table-${version}";

While at it, you could also change

```suggestion
  pname = "ibus-table";
```
