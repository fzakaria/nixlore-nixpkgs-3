From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 19:21:50 +0000
Message-ID: <53769.rc246889330@nixpkgs.nixlore.dev>
In-Reply-To: <53769.patch.9b4728d50a4f@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev> <53769.patch.9b4728d50a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#discussion_r246889330
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchurl {
> +    url = "http://downloads.openmicroscopy.org/bio-formats/${version}/artifacts/bftools.zip";
> +    sha256 = "02x8p07z7js41kgiblkr9k8v9v4ka8rm7pg3f1vy9s5p6hmpfvnx";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./* $out/

Is there are reason to put things at the root of the derivation ? `$out/bin$` should be enough.
