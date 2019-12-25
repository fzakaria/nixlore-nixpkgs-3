From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Wed, 25 Dec 2019 09:19:27 +0000
Message-ID: <76185.rc361286846@nixpkgs.nixlore.dev>
In-Reply-To: <76185.rc361231386@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.rc361231386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361286846
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/medusalix/xow/archive/v${version}.tar.gz";
> +    sha256 = "0a7621i4ig6wmd8gyq1lcfxgl4adbq8h2640yvj33cs858d6iz70";
> +  };
> +
> +  makeFlags = "BUILD=RELEASE";
> +  enableParallelBuilding = true;
> +  buildInputs = [ libusb git ];

Works fine with `gitMinimal` inside `nativeBuildInputs`. Thanks!
