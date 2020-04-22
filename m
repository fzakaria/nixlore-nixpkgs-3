From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Wed, 22 Apr 2020 20:30:16 +0000
Message-ID: <84117.rc413307660@nixpkgs.nixlore.dev>
In-Reply-To: <84117.r398561983@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.r398561983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r413307660
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu-mainline/default.nix b/pkgs/misc/emulators/yuzu-mainline/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  preConfigure = ''
> +    sed -n 's,^ *path = \(.*\),\1,p' .gitmodules | while read path; do
> +      mkdir "$path/.git"
> +    done
> +  '';
> +
> +  nativeBuildInputs = [ cmake libressl ];
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];

I believe this is already implied.
