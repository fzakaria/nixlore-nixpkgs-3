From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.1.7.101 -> 4.1.8
Date: Tue, 12 Mar 2019 19:19:38 +0000
Message-ID: <57511.rc264844772@nixpkgs.nixlore.dev>
In-Reply-To: <57511.patch.2001ceb7ae82@nixpkgs.nixlore.dev>
References: <57511@nixpkgs.nixlore.dev> <57511.patch.2001ceb7ae82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57511#discussion_r264844772
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
> @@ -5,39 +5,46 @@
> [...]
>      qtmultimedia qtx11extras
> -    python3
>    ] ++ lib.optional (stdenv.hostPlatform.isi686 || stdenv.hostPlatform.isx86_64) vc;
>  
>    NIX_CFLAGS_COMPILE = [ "-I${ilmbase.dev}/include/OpenEXR" ];
>  
> +  cmakeFlags = [
> +                 "-DPYQT5_SIP_DIR=${python3Packages.pyqt5}/share/sip/PyQt5"

Interesting indentation here.

I would prefer this to be like
```
cmakeFlags = [ 
  "...."
  "..."
];
