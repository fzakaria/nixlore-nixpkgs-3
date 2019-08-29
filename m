From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Thu, 29 Aug 2019 16:47:23 +0000
Message-ID: <66600.rc319169946@nixpkgs.nixlore.dev>
In-Reply-To: <66600.patch.d25bf0495ccf@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev> <66600.patch.d25bf0495ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#discussion_r319169946
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    sha256 = "19lhndjv7v9w6nmszry63zh5rqii9v7wvsbpc2n6q606hyz955g2";
> +  } + "/patches/patch0.txt";
> +in
> +stdenv.mkDerivation rec {
> +  name = "sasquatch";
> +
> +  src = fetchurl {
> +    url = "https://downloads.sourceforge.net/project/squashfs/squashfs/squashfs4.3/squashfs4.3.tar.gz";

-> `url = mirror://sourceforge/squashfs/squashfs4.3.tar.gz;`
