From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fcmaes: init at 0.9.5.7
Date: Mon, 30 Mar 2020 17:01:55 +0000
Message-ID: <83787.rc400350172@nixpkgs.nixlore.dev>
In-Reply-To: <83787.patch.26fb98c1e34e@nixpkgs.nixlore.dev>
References: <83787@nixpkgs.nixlore.dev> <83787.patch.26fb98c1e34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83787#discussion_r400350172
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fcmaes/default.nix b/pkgs/development/python-modules/fcmaes/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  preConfigure = ''
> +    sed -i '/clang/d' _fcmaescpp/CMakeLists.txt
> +    sed -i 's!../fcmaes!../fcmaes/lib!' _fcmaescpp/CMakeLists.txt
> +    sed -i 's/sudo//' _fcmaescpp/install.sh
> +  '';
> +
> +  preBuild = ''

Comment about building C++ version of lib (+ python version)
