From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glimpse: init at 0.1.2
Date: Tue, 03 Mar 2020 21:10:55 +0000
Message-ID: <81563.rc387295637@nixpkgs.nixlore.dev>
In-Reply-To: <81563.rc386891702@nixpkgs.nixlore.dev>
References: <81563@nixpkgs.nixlore.dev> <81563.rc386891702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81563#discussion_r387295637
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19399,6 +19399,18 @@ in
> [...]
> +  glimpse = callPackage ../applications/graphics/glimpse {
> +    gegl = gegl_0_4;
> +    lcms = lcms2;
> +    inherit (darwin.apple_sdk.frameworks) AppKit Cocoa;
> +  };
> +
> +  glimpse-with-plugins = callPackage ../applications/graphics/glimpse/wrapper.nix {
> +    plugins = null; # All packaged plugins enabled, if not explicit plugin list supplied

this is also an issue with the documentation for gimp. should i add another commit to fix it for them as well?
