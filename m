From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Fri, 29 May 2026 17:14:20 +0000
Message-ID: <519313.rc3325871917@nixpkgs.nixlore.dev>
In-Reply-To: <519313.patch.aae3df1ecc2b@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.patch.aae3df1ecc2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3325871917
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260529171420.sUYDdiQbeDXr6I1yNJno2yP5j1WVXcJ3ISOGsFWdwQg@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -91,177 +110,75 @@ let
> [...]
> +      driverArgs
> +      // {
> +        inherit libsOnly;
> +        lib32 =
> +          if libsOnly then
> +            null
> +          else
> +            (pkgsi686Linux.callPackage ./utils.nix (

I can't track this logic from the original code; why disable 32-bit libraries if `libsOnly` is true.
