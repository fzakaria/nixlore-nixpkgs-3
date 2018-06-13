From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktorrent: fix build with CMake 3.11
Date: Wed, 13 Jun 2018 21:30:42 +0000
Message-ID: <41944.rc195242579@nixpkgs.nixlore.dev>
In-Reply-To: <41944.patch.0b8e92a7fde6@nixpkgs.nixlore.dev>
References: <41944@nixpkgs.nixlore.dev> <41944.patch.0b8e92a7fde6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41944#discussion_r195242579
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/ktorrent/default.nix b/pkgs/applications/networking/p2p/ktorrent/default.nix
> @@ -22,6 +22,14 @@ stdenv.mkDerivation rec {
>      libktorrent taglib libgcrypt kplotting
>    ];
>  
> +  patches = [
> +    # Fix build with CMake 3.11
> +    (fetchpatch {
> +      url = "https://cgit.kde.org/ktorrent.git/patch/?id=672c5076de7e3a526d9bdbb484a69e9386bc49f8";
> +      sha256 = "10pvs8wnlv1f1bgd3zys40a6lrrw2m0swancv7gj4pwpb9p28qwy";

incorrect hash sum:

```
fixed-output derivation produced path '/nix/store/dn9w2hdcwcihwdj62ymwprxfn0nq73li-?id=672c5076de7e3a526d9bdbb484a69e9386bc49f8' with sha256 hash '1cn4rnbhadrsxqx50fawpd747azskavbjraygr6s11rh1wbfrxid' instead of the expected hash '10pvs8wnlv1f1bgd3zys40a6lrrw2m0swancv7gj4pwpb9p28qwy'
```
