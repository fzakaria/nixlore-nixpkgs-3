From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Mon, 04 Mar 2019 20:28:18 +0000
Message-ID: <55422.rc262229294@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.3bfff36bdc05@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.3bfff36bdc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r262229294
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  preConfigure = ''
> +    sed -i 's/_lib_static//' libpoolprotocols/CMakeLists.txt
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/ethminer --set LD_LIBRARY_PATH "${pkgs.linuxPackages.nvidia_x11}/lib"

If you need to get it working properly with opengl drivers, you should wrap it with `--prefix LD_LIBRARY_PATH : /run/opengl-driver/lib`. This here would only work for a specific nvidia driver.
