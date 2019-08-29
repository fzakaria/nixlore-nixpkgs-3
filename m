From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Thu, 29 Aug 2019 16:43:36 +0000
Message-ID: <66600.rc319168426@nixpkgs.nixlore.dev>
In-Reply-To: <66600.rc317424893@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev> <66600.rc317424893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#discussion_r319168426
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rev = "3e0cc40fc6dbe32bd3a5e6c553b3320d5d91ceed";
> +    sha256 = "19lhndjv7v9w6nmszry63zh5rqii9v7wvsbpc2n6q606hyz955g2";
> +  } + "/patches/patch0.txt";
> +in
> +stdenv.mkDerivation rec {
> +  name = "sasquatch";
> +
> +  src = fetchurl {

Given your comments below I now understand that this patch is very specific in the target and any version change in `squashfs-tools` may or may not be even be supported by `sasquatch`. You should not use the `squashfs-tools` from nixpkgs.
