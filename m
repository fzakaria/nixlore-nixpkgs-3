From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beadwork: fix tests on aarch64-linux
Date: Wed, 16 Dec 2026 10:18:26 +0000
Message-ID: <602925.rc4944175987@nixpkgs.nixlore.dev>
In-Reply-To: <602925.patch.c4401c7575e8@nixpkgs.nixlore.dev>
References: <602925@nixpkgs.nixlore.dev> <602925.patch.c4401c7575e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602925#discussion_r4944175987
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216101826._piAlSRJhsd8Iw6lFa96vNaIjHBOKo-mkWAo_C6E0No@z>

> diff --git a/pkgs/by-name/be/beadwork/package.nix b/pkgs/by-name/be/beadwork/package.nix
> @@ -20,6 +21,14 @@ buildGoModule (finalAttrs: {
>  
>    vendorHash = "sha256-LjqZSI7F3C8GyNrPK/BwG9QTmNg89hFAvhUuBjmbHTU=";
>  
> +  patches = [
> +    # TestFindAsset's fake release has no linux_arm64 asset
> +    (fetchpatch {
> +      url = "https://github.com/jallum/beadwork/commit/d018fa5b5d1a8220aa02224080174aa127214cf4.patch";

Since this patch is from an open PR, why not vendor the patch and add a link to the open PR in a comment instead? per https://github.com/NixOS/nixpkgs/blob/f0df55943214461da2f625deef47871c488578d7/pkgs/README.md?plain=1#L648-L649
