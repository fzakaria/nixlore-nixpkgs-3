From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cc-wrapper: Fix bug if dynamicLinker not found
Date: Sun, 05 Nov 2017 15:39:42 +0000
Message-ID: <31209.rc148960773@nixpkgs.nixlore.dev>
In-Reply-To: <31209.patch.3a63fc1258bc@nixpkgs.nixlore.dev>
References: <31209@nixpkgs.nixlore.dev> <31209.patch.3a63fc1258bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31209#discussion_r148960773
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -286,7 +286,7 @@ stdenv.mkDerivation {
>          *) echo "Multiple dynamic linkers found for platform '${targetPlatform.config}'." >&2;;
>        esac
>  
> -      if [ -n "$dynamicLinker" ]; then
> +      if [ -n "''${dynamicLinker:-}" ]; then

This is correct, good catch.
