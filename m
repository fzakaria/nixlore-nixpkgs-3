From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp-with-plugins: Fix build errors with exiv2-0.27.1
Date: Sat, 06 Jul 2019 01:02:44 +0000
Message-ID: <64353.rc300815211@nixpkgs.nixlore.dev>
In-Reply-To: <64353@nixpkgs.nixlore.dev>
References: <64353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64353#discussion_r300815211
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/patches/lensfun-Add-missing-header-file.patch b/pkgs/applications/graphics/gimp/plugins/patches/lensfun-Add-missing-header-file.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/src/gimplensfun.cpp
> ++++ b/src/gimplensfun.cpp
> +@@ -31,6 +31,7 @@
> + #include <libgimp/gimp.h>
> + #include <libgimp/gimpui.h>
> +
> ++#include <exiv2/error.hpp>
> + #include <exiv2/image.hpp>

Upstream discourages from using individual header files since it breaks build, so you should just use
`#include <exiv2/exiv2.hpp>`
