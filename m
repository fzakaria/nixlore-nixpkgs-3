From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataract: init at 1.1.0 and HEAD
Date: Mon, 02 Jan 2017 11:28:26 +0000
Message-ID: <21307.rc94310766@nixpkgs.nixlore.dev>
In-Reply-To: <21307.patch.dbf89d6dec5a@nixpkgs.nixlore.dev>
References: <21307@nixpkgs.nixlore.dev> <21307.patch.dbf89d6dec5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21307#discussion_r94310766
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cataract/default.nix b/pkgs/applications/misc/cataract/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +, automake
> +, glib
> +, pkgconfig
> +, libxml2
> +, exiv2
> +, imagemagick }:
> +
> +import ./build.nix {

If you use `callPackage`,
you can skip passing all dependencies to build.nix
```
{ callPackage }:
callPackage ./build.nix {
  version = "v1.1.0";
  # ...
}
```
