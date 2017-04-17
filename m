From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocker: init at 1.3.0
Date: Mon, 17 Apr 2017 15:24:39 +0000
Message-ID: <24966.rc111757818@nixpkgs.nixlore.dev>
In-Reply-To: <24966.patch.0171e66493d8@nixpkgs.nixlore.dev>
References: <24966@nixpkgs.nixlore.dev> <24966.patch.0171e66493d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24966#discussion_r111757818
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/rocker/default.nix b/pkgs/tools/virtualization/rocker/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "1.3.0";
> +  name = "rocker-${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/grammarly/rocker/releases/download/${version}/rocker_linux_amd64.tar.gz";
> +    sha256 = "0jcxphkarzicxif2virdr7d7kym0961ca5l59cxmaqxa46l6k5x0";
> +  };

What was the reason for not using `go2nix` to build a go package from source?
