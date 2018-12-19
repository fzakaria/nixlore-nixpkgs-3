From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Flexget: 2.17.14 -> 2.17.20 & Python: 2.7 -> 3.6
Date: Wed, 19 Dec 2018 17:13:11 +0000
Message-ID: <52529.rc243001723@nixpkgs.nixlore.dev>
In-Reply-To: <52529.rc242974623@nixpkgs.nixlore.dev>
References: <52529@nixpkgs.nixlore.dev> <52529.rc242974623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52529#discussion_r243001723
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -36,22 +36,25 @@ with python'.pkgs;
> [...]
> +    sha256 = "1hw16rn3wsc3adkx5ja16cxc9ic7jv2hhkcbxfb7wkym5r4gk7m0";
>    };
>  
>    postPatch = ''
>      # remove dependency constraints
>      sed 's/==\([0-9]\.\?\)\+//' -i requirements.txt
> +    # Set python to 3.6
> +    sed -i -e 's/py27/py36/g' setup.cfg

cherrypy won't work with python27 anymore. That's the whole reason for going for python 36
