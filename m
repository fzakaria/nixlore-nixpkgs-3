From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: fix build with rust 1.100
Date: Sat, 26 Dec 2026 08:58:19 +0000
Message-ID: <607488.rc5059740518@nixpkgs.nixlore.dev>
In-Reply-To: <607488.rc5059737139@nixpkgs.nixlore.dev>
References: <607488@nixpkgs.nixlore.dev> <607488.rc5059737139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607488#discussion_r5059740518
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -52,6 +52,11 @@ rustPlatform.buildRustPackage {
>  
>    cargoHash = "sha256-1qLE1UeP2i0xaOGLniZzdjIkBbme6rctGfcO9Kfoh5E=";
>  
> +  patches = [
> +    # Fix build with rust ≥1.100: https://gitlab.com/veloren/veloren/-/merge_requests/5492

I think both patterns are fine
