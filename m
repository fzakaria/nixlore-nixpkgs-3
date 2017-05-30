From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google compute image
Date: Tue, 30 May 2017 12:25:40 +0000
Message-ID: <26214.rc119083909@nixpkgs.nixlore.dev>
In-Reply-To: <26214.patch.812346c9c9d3@nixpkgs.nixlore.dev>
References: <26214@nixpkgs.nixlore.dev> <26214.patch.812346c9c9d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26214#discussion_r119083909
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  postInstall = ''
> +    # allows to install the package in `services.udev.packages` in NixOS
> +    mkdir -p $out/lib/udev/rules.d
> +    cp -r google_config/udev/*.rules $out/lib/udev/rules.d
> +  '';
> +
> +  propagatedBuildInputs = with pythonPackages; [ boto setuptools ];

Curious why this would depend on `boto` 😮
