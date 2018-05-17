From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure build/hostPatform when cross compiling from macOS
Date: Thu, 17 May 2018 13:38:08 +0000
Message-ID: <40639.rc188959771@nixpkgs.nixlore.dev>
In-Reply-To: <40639.patch.2c7742653c99@nixpkgs.nixlore.dev>
References: <40639@nixpkgs.nixlore.dev> <40639.patch.2c7742653c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40639#discussion_r188959771
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10489,7 +10489,7 @@ with pkgs;
>      else callPackage ../development/libraries/libunwind { };
>  
>    libuv = callPackage ../development/libraries/libuv {
> -    inherit (darwin.apple_sdk.frameworks) ApplicationServices CoreServices;
> +    inherit (buildPackages.darwin.apple_sdk.frameworks) ApplicationServices CoreServices;

Same as above.
