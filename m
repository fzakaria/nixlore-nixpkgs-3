From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 21:20:13 +0000
Message-ID: <53769.rc246924847@nixpkgs.nixlore.dev>
In-Reply-To: <53769.rc246889330@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev> <53769.rc246889330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#discussion_r246924847
X-GitHub-Login: veprbl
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

I agree with @symphorien . If we wanted to do things according to FHS then bf.sh would go to libexec/ and the jar file would probably go to share/java/. The xml file is probably just garbage.
