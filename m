From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: init at jul17a
Date: Thu, 13 Jul 2017 13:19:48 +0000
Message-ID: <27138.rc127213479@nixpkgs.nixlore.dev>
In-Reply-To: <27138.patch.97fb842629c8@nixpkgs.nixlore.dev>
References: <27138@nixpkgs.nixlore.dev> <27138.patch.97fb842629c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27138#discussion_r127213479
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/gildas/default.nix b/pkgs/applications/science/astronomy/gildas/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchurl {
> +    url = "http://www.iram.fr/~gildas/dist/gildas-src-${srcVersion}.tar.gz";
> +    sha256 = "060vha4af2xamk0fvriqr6rgq4zayy4k6l5y6kj3h5cv9b4yiqzq";
> +  };
> +
> +  enableParallelBuilding = false;
> +
> +  nativeBuildInputs = [ pkgconfig groff perl getopt gfortran python27 python27Packages.numpy ];

Is `numpy`  a runtime dependency of this application?
