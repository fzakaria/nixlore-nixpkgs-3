From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: 0.0.20180524 -> 0.0.20180531
Date: Fri, 08 Jun 2018 14:38:53 +0000
Message-ID: <41649.rc194078531@nixpkgs.nixlore.dev>
In-Reply-To: <41649.patch.502472511898@nixpkgs.nixlore.dev>
References: <41649@nixpkgs.nixlore.dev> <41649.patch.502472511898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41649#discussion_r194078531
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-tools/default.nix b/pkgs/tools/networking/wireguard-tools/default.nix
> @@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchzip {
>      url = "https://git.zx2c4.com/WireGuard/snapshot/WireGuard-${version}.tar.xz";
> -    sha256 = "ff653095cc0e4c491ab6cd095ddf5d1db207f48f947fb92873a73220363f423c";
> +    sha256 = "0944zxmpx2cs71nxl7rcyhpqlwplkzd7jsf1n66vflngw2sjxm03";

The checksum is calculated over the content of the zip archive as it was unclear whether cgit might regenerate archives resulting in a different hash. `nix-prefetch-url --unpack url` can be used to generate those.
