From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Sat, 31 Aug 2019 22:48:51 +0000
Message-ID: <66600.rc319738403@nixpkgs.nixlore.dev>
In-Reply-To: <66600.patch.d25bf0495ccf@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev> <66600.patch.d25bf0495ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#discussion_r319738403
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    rev = "3e0cc40fc6dbe32bd3a5e6c553b3320d5d91ceed";
> +    sha256 = "19lhndjv7v9w6nmszry63zh5rqii9v7wvsbpc2n6q606hyz955g2";
> +  } + "/patches/patch0.txt";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "sasquatch";
> +  version = "4.3";
> +  name = "${pname}-${version}";

How did that sneak in? If you set `pname` and `version` then you don't need to set `name` as `name = "${pname}-${version};` is already implied.
