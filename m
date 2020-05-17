From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 11:57:58 +0000
Message-ID: <75435.rc426252810@nixpkgs.nixlore.dev>
In-Reply-To: <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426252810
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
> @@ -46,23 +54,36 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  preConfigure = ''
> +    substituteInPlace meson.build --replace \
> +      "polkit_gobject_dep.get_pkgconfig_variable('policydir')" \
> +      "'$out/share/polkit-1/actions'"
> +
> +    substituteInPlace meson.build --replace \
> +      "dbus_dep.get_pkgconfig_variable('interfaces_dir')" \

See `man pkg-config`:

```
       PKG_CONFIG_$PACKAGE_$VARIABLE
              Overrides  the  variable  VARIABLE in the package PACKAGE. The environment variable should have the package name and package variable upper cased with non-alphanumeric characters converted to
              underscores. For example, setting PKG_CONFIG_GLADEUI_2_0_CATALOGDIR will override the variable "catalogdir" in the "gladeui-2.0" package.
```
