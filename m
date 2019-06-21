From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: fix darwin build
Date: Fri, 21 Jun 2019 22:42:01 +0000
Message-ID: <63627.rc296413889@nixpkgs.nixlore.dev>
In-Reply-To: <63627.rc296411356@nixpkgs.nixlore.dev>
References: <63627@nixpkgs.nixlore.dev> <63627.rc296411356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63627#discussion_r296413889
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
> @@ -41,18 +42,20 @@ stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optional stdenv.isDarwin CoreServices;
>  
>    propagatedBuildInputs = [ glib ];
>  
>    mesonFlags = [
>      # Enables all features, so that we know when new dependencies are necessary.
> -    "-Dauto_features=enabled"
> +    # "-Dauto_features=enabled"

Other than patching it, I do not think so.

You can disable it by using

`-Dunwind=disabled`

as per https://gitlab.freedesktop.org/gstreamer/gstreamer/blob/c34fe82b5badf3c82d81f5baa4187d599aa6f9df/meson_options.txt#L22

but that will also remove unwind support on Darwin. If you want to support that, you can replace the following line

https://gitlab.freedesktop.org/gstreamer/gstreamer/blob/c34fe82b5badf3c82d81f5baa4187d599aa6f9df/meson.build#L349

by

```meson
unwind_dep = cc.find_library('unwind', required : get_option('libunwind'))
```

on Darwin.
