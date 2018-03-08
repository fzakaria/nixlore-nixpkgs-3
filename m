From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add sundials
Date: Thu, 08 Mar 2018 18:25:13 +0000
Message-ID: <36526.rc173246851@nixpkgs.nixlore.dev>
In-Reply-To: <36526.patch.46f9e1063618@nixpkgs.nixlore.dev>
References: <36526@nixpkgs.nixlore.dev> <36526.patch.46f9e1063618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36526#discussion_r173246851
X-GitHub-Login: mpickering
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

You can say `cmakeFlags = ...` as a top-level attribute rather than setting it in preConfigure I believe.
