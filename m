From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: 7.1.1 -> 8.2.0
Date: Mon, 11 May 2020 21:45:28 +0000
Message-ID: <87544.rc423338359@nixpkgs.nixlore.dev>
In-Reply-To: <87544.rc423316184@nixpkgs.nixlore.dev>
References: <87544@nixpkgs.nixlore.dev> <87544.rc423316184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87544#discussion_r423338359
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14872,6 +14872,14 @@ in
> [...]
> +    inherit (darwin) libobjc;
> +    inherit (darwin.apple_sdk.libs) xpc;
> +    inherit (darwin.apple_sdk.frameworks) Cocoa CoreServices DiskArbitration
> +                                          IOKit CFNetwork Security ApplicationServices
> +                                          CoreText IOSurface ImageIO OpenGL GLUT;
> +  };
> +
> +  vtk7 = callPackage ../development/libraries/vtk/7.x.nix {

Fixed, thanks.
