From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: fix build with rust 1.100
Date: Sat, 26 Dec 2026 09:54:03 +0000
Message-ID: <607488.rc5059933401@nixpkgs.nixlore.dev>
In-Reply-To: <607488.rc5059737139@nixpkgs.nixlore.dev>
References: <607488@nixpkgs.nixlore.dev> <607488.rc5059737139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607488#discussion_r5059933401
X-GitHub-Login: rnhmjoj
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

When just cherry-picking a commit it is better to use fetchpatch: it makes clear what's the source, that is hasn't been tampered with and it does not clutter nixpkgs history with more files.
