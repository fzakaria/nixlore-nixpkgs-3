From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xvfb-run: clean up and update package
Date: Thu, 28 Nov 2019 16:29:46 +0000
Message-ID: <74499.rc351868408@nixpkgs.nixlore.dev>
In-Reply-To: <74499.patch.a7a82a0dbf1f@nixpkgs.nixlore.dev>
References: <74499@nixpkgs.nixlore.dev> <74499.patch.a7a82a0dbf1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74499#discussion_r351868408
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
> @@ -1,29 +1,38 @@
> [...]
> -      --prefix PATH : ${stdenv.lib.makeBinPath [ getopt xorgserver xauth which utillinux gawk coreutils ]}
> +      --prefix PATH : ${stdenv.lib.makeBinPath [ getopt xorgserver xauth utillinux gawk coreutils ]}
>    '';
>  
>    meta = with stdenv.lib; {
> +    description = "A wrapper for the Xvfb command which simplifies the task of running commands";
> +    homepage = src.meta.homepage +  "debian/local";
> +    license = licenses.mit;

Where did you find this? Are you sure that is not just a license of Xorg? The manpage contains `gpl2Plus`.
