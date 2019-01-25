From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxing-cpp: init at git-20180320
Date: Fri, 25 Jan 2019 11:57:57 +0000
Message-ID: <54572.rc250960284@nixpkgs.nixlore.dev>
In-Reply-To: <54572.patch.ff84ef3305a6@nixpkgs.nixlore.dev>
References: <54572@nixpkgs.nixlore.dev> <54572.patch.ff84ef3305a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54572#discussion_r250960284
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/zxing-cpp/default.nix b/pkgs/tools/graphics/zxing-cpp/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "glassechidna";
> +    repo = "zxing-cpp";
> +    rev = "5aad4744a3763d814df98a18886979893e638274";
> +    sha256 = "07xshbh656a26bi8bii6ffw3fahnfj6755f6ybmmmplk55xxnlg8";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig cmake makeWrapper ];
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];

Apparently this is unnecessary: https://github.com/NixOS/nixpkgs/blob/e51f959fc769dd83c320d823f75ec306f7992497/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L76
