From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: apply fix for fdk-aac v2.0.0
Date: Fri, 04 Jan 2019 10:20:05 +0000
Message-ID: <53008.rc245259520@nixpkgs.nixlore.dev>
In-Reply-To: <53008.rc245060626@nixpkgs.nixlore.dev>
References: <53008@nixpkgs.nixlore.dev> <53008.rc245060626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53008#discussion_r245259520
X-GitHub-Login: nyanloutre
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

This is strange:
```
➜ nix-prefetch-url https://patch-diff.githubusercontent.com/raw/obsproject/obs-studio/pull/1557.diff
path is '/nix/store/raqc9k54zjgmxn7lwqmn0ycyhnjsr179-1557.diff'
0xq3sh1g8j58mpa4ryi9agqqpr41prrzagxmqafkbgfv6fjv3h0c
```

~~I think there might be some difference between how `nix-prefetch-url` and `fetchpatch` compute their hashes.~~

Answer is that fetchpatch is normalizing the patch (and change the resulting hash): https://github.com/NixOS/nixpkgs/blob/b27b443e145863b5b7f502d8beccb6767572f3c3/pkgs/build-support/fetchpatch/default.nix
