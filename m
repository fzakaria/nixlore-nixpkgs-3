From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beadwork: fix tests on aarch64-linux
Date: Wed, 16 Dec 2026 10:35:54 +0000
Message-ID: <602925.rc4944416671@nixpkgs.nixlore.dev>
In-Reply-To: <602925.rc4944175987@nixpkgs.nixlore.dev>
References: <602925@nixpkgs.nixlore.dev> <602925.rc4944175987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602925#discussion_r4944416671
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beadwork/package.nix b/pkgs/by-name/be/beadwork/package.nix
> @@ -20,6 +21,14 @@ buildGoModule (finalAttrs: {
>  
>    vendorHash = "sha256-LjqZSI7F3C8GyNrPK/BwG9QTmNg89hFAvhUuBjmbHTU=";
>  
> +  patches = [
> +    # TestFindAsset's fake release has no linux_arm64 asset
> +    (fetchpatch {
> +      url = "https://github.com/jallum/beadwork/commit/d018fa5b5d1a8220aa02224080174aa127214cf4.patch";

oh yeah that's fair, pushed
