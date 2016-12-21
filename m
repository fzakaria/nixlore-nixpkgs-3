From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Worldengine
Date: Wed, 21 Dec 2016 13:42:39 +0000
Message-ID: <21321.rc93439102@nixpkgs.nixlore.dev>
In-Reply-To: <21321.rc93435542@nixpkgs.nixlore.dev>
References: <21321@nixpkgs.nixlore.dev> <21321.rc93435542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21321#discussion_r93439102
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -27805,6 +27805,36 @@ in {
> [...]
> +      substituteInPlace setup.py \
> +        --replace pypng>=0.0.18 purepng \
> +        --replace 'numpy>=1.9.2, <= 1.10.0.post2' 'numpy' \
> +        --replace 'argparse==1.2.1' 'argparse' \
> +        --replace 'protobuf==3.0.0a3' 'protobuf' \
> +    '';
> +      # --replace 'noise==1.2.2' 'noise' \
> +      # --replace 'PyPlatec==1.4.0' 'PyPlatec' \

I wrote the code to drop all specific version, but those 2 are actually the versions on nixpkgs, so I commented them out. I guess it's pointless now, will remove.
