From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manta: init 1.6.0
Date: Sun, 12 Jan 2020 08:42:56 +0000
Message-ID: <75755.rc365566660@nixpkgs.nixlore.dev>
In-Reply-To: <75755.patch.ffa5aa7d510d@nixpkgs.nixlore.dev>
References: <75755@nixpkgs.nixlore.dev> <75755.patch.ffa5aa7d510d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75755#discussion_r365566660
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/manta/default.nix b/pkgs/applications/science/biology/manta/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1711xkcw8rpw9xv3bbm7v1aryjz4r341rkq5255192dg38sgq7w2";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ zlib python2 ];
> +  postFixup = ''
> +    sed -i 's|/usr/bin/env python2|${python2}/bin/python|' $out/lib/python/makeRunScript.py

${python2.interpreter}
