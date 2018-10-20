From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MCFM: init at 8.2
Date: Sat, 20 Oct 2018 12:12:45 +0000
Message-ID: <48674.rc226825437@nixpkgs.nixlore.dev>
In-Reply-To: <48674.rc226468241@nixpkgs.nixlore.dev>
References: <48674@nixpkgs.nixlore.dev> <48674.rc226468241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48674#discussion_r226825437
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/MCFM/default.nix b/pkgs/applications/science/physics/MCFM/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchurl {
> +    url = "https://mcfm.fnal.gov/${name}.tar.gz";
> +    sha256 = "1z9vm3dsy4sf3n8vhrkif5hh4yv59fwsfd98vhwjbsfbsf13fph7";
> +  };
> +
> +  preConfigure = ''
> +    substituteInPlace makefile \
> +      --replace "PDFROUTINES = NATIVE" "PDFROUTINES = LHAPDF" \

Do you have a link to the documentation? I was not able to find any reference.
