From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add sundials
Date: Thu, 08 Mar 2018 21:19:59 +0000
Message-ID: <36526.rc173294645@nixpkgs.nixlore.dev>
In-Reply-To: <36526.rc173246851@nixpkgs.nixlore.dev>
References: <36526@nixpkgs.nixlore.dev> <36526.rc173246851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36526#discussion_r173294645
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sundials/default.nix b/pkgs/development/libraries/sundials/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchurl {
> +  url = "https://computation.llnl.gov/projects/${pname}/download/${pname}-${version}.tar.gz";
> +  sha256 = "0fnlrpj6qjamxahd70r4vsgv85kxbgh93gxqk5xzf9ln6a7jzm8q";
> +  };
> +
> +  preConfigure = ''
> +    export cmakeFlags="-DCMAKE_INSTALL_PREFIX=$out -DEXAMPLES_INSTALL_PATH=$out/share/examples $cmakeFlags"

Yes, that should be possible. See [here](https://github.com/NixOS/nixpkgs/blob/105255e6f5c6854ee9629ff1274f19711806399a/pkgs/applications/science/robotics/yarp/default.nix#L18-L22) for an example.
