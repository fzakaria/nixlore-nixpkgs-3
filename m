From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: init at jul17a
Date: Thu, 19 Oct 2017 09:14:16 +0000
Message-ID: <27138.rc145641589@nixpkgs.nixlore.dev>
In-Reply-To: <27138.rc127213479@nixpkgs.nixlore.dev>
References: <27138@nixpkgs.nixlore.dev> <27138.rc127213479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27138#discussion_r145641589
X-GitHub-Login: smaret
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

> Is `numpy` a runtime dependency of this application?

Yes, it is.
