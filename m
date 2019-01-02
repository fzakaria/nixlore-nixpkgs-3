From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Make build options configurable
Date: Wed, 02 Jan 2019 19:19:27 +0000
Message-ID: <53222.rc244826967@nixpkgs.nixlore.dev>
In-Reply-To: <53222.rc244820041@nixpkgs.nixlore.dev>
References: <53222@nixpkgs.nixlore.dev> <53222.rc244820041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53222#discussion_r244826967
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -46,79 +216,39 @@ in stdenv.mkDerivation rec {
> [...]
> +      "-Ddbuspolicydir=$out/etc/dbus-1/system.d"
> +      "-Ddbussessionservicedir=$out/share/dbus-1/services"
> +      "-Ddbussystemservicedir=$out/share/dbus-1/system-services"
> +      "-Dpamconfdir=$out/etc/pam.d"
> +      "-Dpkgconfigdatadir=$dev/share/pkgconfig"
> +      "-Dpkgconfiglibdir=$dev/lib/pkgconfig"
> +      "-Drootlibdir=$lib/lib"
> +      "-Drootprefix=$out"

Derivation attributes can now reference the outputs of the derivation using the placeholder builtin function. For example, the attribute
```
configureFlags = "--prefix=${placeholder "out"} --includedir=${placeholder "dev"}";
```
will cause the configureFlags environment variable to contain the actual store paths corresponding to the out and dev outputs.
