From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: apply fix for fdk-aac v2.0.0
Date: Thu, 03 Jan 2019 16:44:54 +0000
Message-ID: <53008.rc245060626@nixpkgs.nixlore.dev>
In-Reply-To: <53008.patch.7241b1355c6d@nixpkgs.nixlore.dev>
References: <53008@nixpkgs.nixlore.dev> <53008.patch.7241b1355c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53008#discussion_r245060626
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -39,6 +40,13 @@ in stdenv.mkDerivation rec {
>      sha256 = "0ri9qkqk3h71b1a5bwpjzqdr21bbmfqbykg48l779d20zln23n1i";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/obsproject/obs-studio/pull/1557.diff";
> +      sha256 = "0xq3sh1g8j58mpa4ryi9agqqpr41prrzagxmqafkbgfv6fjv3h0c";

I'm guessing the patch has changed : 

```
fixed-output derivation produced path '/nix/store/ij8k22jgavc1nzjvj4hy72av4iwlfswg-1557.diff' with sha256 hash '162fnkxh2wyn6wrrm1kzv7c2mn96kx35vlmk2qwn1nqlifbpsfyq' instead of the expected hash '0xq3sh1g8j58mpa4ryi9agqqpr41prrzagxmqafkbgfv6fjv3h0c'
```
