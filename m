From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Brother MFC-L2740DW drivers
Date: Tue, 03 Jul 2018 13:20:28 +0000
Message-ID: <42905.rc199803690@nixpkgs.nixlore.dev>
In-Reply-To: <42905.patch.cc7fba1ce3e1@nixpkgs.nixlore.dev>
References: <42905@nixpkgs.nixlore.dev> <42905.patch.cc7fba1ce3e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42905#discussion_r199803690
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcl2740dwlpr/default.nix b/pkgs/misc/cups/drivers/mfcl2740dwlpr/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ dpkg makeWrapper ];
> +
> +  phases = [ "installPhase" ];
> +
> +  installPhase = ''
> +    dpkg-deb -x $src $out

Use `unpackPhase = "dpkg-deb -x $src $out"` instead, setting `phases` explicitly should be avoided if possible. Also applies to the other derivation.
