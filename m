From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nagios: 4.0.8 -> 4.2.3 (for CVE)
Date: Mon, 28 Nov 2016 11:37:40 +0000
Message-ID: <20763.rc89764188@nixpkgs.nixlore.dev>
In-Reply-To: <20763.patch.5b6d52b4fb73@nixpkgs.nixlore.dev>
References: <20763@nixpkgs.nixlore.dev> <20763.patch.5b6d52b4fb73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20763#discussion_r89764188
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios/default.nix b/pkgs/servers/monitoring/nagios/default.nix
> @@ -1,16 +1,16 @@
> [...]
>      url = "mirror://sourceforge/nagios/nagios-4.x/${name}/${name}.tar.gz";
> -    sha256 = "0jyad39wa318613awlnpczrrakvjcipz8qp1mdsig1cp1hjqs9lb";
> +    sha256 = "0p16sm5pkbzf4py30hwzm38194cl23wfzsvkhk4jkf3p1fq7xvl3";
>    };
>  
>    patches = [ ./nagios.patch ];
> -  buildInputs = [ php perl gd libpng zlib ];
> +  buildInputs = [ php perl gd libpng zlib unzip ];

Does something about the patch for the CVE involve needing unzip? This is fine of course, but looks a bit like a mistake.
