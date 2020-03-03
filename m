From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glimpse: init at 0.1.2
Date: Tue, 03 Mar 2020 09:26:30 +0000
Message-ID: <81563.rc386891702@nixpkgs.nixlore.dev>
In-Reply-To: <81563.patch.bf40cdce5342@nixpkgs.nixlore.dev>
References: <81563@nixpkgs.nixlore.dev> <81563.patch.bf40cdce5342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81563#discussion_r386891702
X-GitHub-Login: gloaming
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

```suggestion
    plugins = null; # All packaged plugins enabled, if no list supplied
```
