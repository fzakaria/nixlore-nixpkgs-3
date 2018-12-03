From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpng: 1.6.35 -> 1.6.36, license v2
Date: Mon, 03 Dec 2018 13:16:36 +0000
Message-ID: <51447.rc238263492@nixpkgs.nixlore.dev>
In-Reply-To: <51447.patch.d37b48d1e4b7@nixpkgs.nixlore.dev>
References: <51447@nixpkgs.nixlore.dev> <51447.patch.d37b48d1e4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51447#discussion_r238263492
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -442,6 +442,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
>      fullName = "libpng License";
>    };
>  
> +  libpng2 = {
> +    fullName = "libpng License v2"; # 1.6.36+
> +    inherit (libpng) url;

Humm no that will point to the SPDX url of the previous/old license.
I think `url` should rather be https://sourceforge.net/p/libpng/code/ci/v1.6.36/tree/LICENSE or http://www.libpng.org/pub/png/src/libpng-LICENSE.txt

At least until SPDX adds a new entry or updates the `libpng` entry.
