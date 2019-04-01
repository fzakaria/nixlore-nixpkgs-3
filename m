From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cypress: init at 3.2.0
Date: Mon, 01 Apr 2019 19:47:22 +0000
Message-ID: <58423.rc271022941@nixpkgs.nixlore.dev>
In-Reply-To: <58423.rc270610851@nixpkgs.nixlore.dev>
References: <58423@nixpkgs.nixlore.dev> <58423.rc270610851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58423#discussion_r271022941
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -0,0 +1,43 @@
> +{stdenv, fetchurl, autoPatchelfHook, xorg, gtk2, gnome2, nss, alsaLib, udev, unzip}:
> +
> +stdenv.mkDerivation rec{
> +  version = "3.2.0";
> +  name = "cypress-${version}";

The simplest thing is something like:

```
cypress = callPackage ../development/web/cypress/default.nix { };
cypress_3_1 = callPackage ../development/web/cypress/3.1.nix { };
```
Where `cypress` is the latest version and `cypress_3_1` is the earlier version needed by some specific package. Each would have their own derivation file to avoid breaking eachother.
