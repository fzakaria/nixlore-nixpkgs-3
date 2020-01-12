From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manta: init 1.6.0
Date: Sun, 12 Jan 2020 01:40:12 +0000
Message-ID: <75755.rc365551793@nixpkgs.nixlore.dev>
In-Reply-To: <75755.rc365543947@nixpkgs.nixlore.dev>
References: <75755@nixpkgs.nixlore.dev> <75755.rc365543947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75755#discussion_r365551793
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/manta/default.nix b/pkgs/applications/science/biology/manta/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "1711xkcw8rpw9xv3bbm7v1aryjz4r341rkq5255192dg38sgq7w2";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ zlib python2 ];
> +  postFixup = ''
> +    pushd $out/lib/python
> +    sed -i 's|/usr/bin/env python2|${python2}/bin/python|' makeRunScript.py

The way the software works is it generates a python script to manage the workflow which the user then executes. This patch is to correct the generated script.
