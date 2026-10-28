From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: add x11Support and waylandSupport flags
Date: Wed, 28 Oct 2026 04:46:23 +0000
Message-ID: <578365.rc4396965514@nixpkgs.nixlore.dev>
In-Reply-To: <578365.patch.2c363469ae7c@nixpkgs.nixlore.dev>
References: <578365@nixpkgs.nixlore.dev> <578365.patch.2c363469ae7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578365#discussion_r4396965514
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028044623.7Ffy9zImoyFMikEcZJVXrtD2djcnR7XUfF3wu4fgH8Y@z>

> diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
> @@ -87,6 +97,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    buildInputs = rpathLibs;
>  
> +  buildFeatures =
> +    [ ] ++ [ (lib.optionals waylandSupport "wayland") ] ++ [ (lib.optionals x11Support "x11") ];

The empty list at the beginning is not necessary. Also the list surrounding each of the options are not necessary either. And since you are only wrapping a single value you can use lib.optional instead of lib optionals. 

So:

```
buildFeatures =
  (lib.optional waylandSupport "wayland")
  ++ (lib.optional x11Support "x11");
```
