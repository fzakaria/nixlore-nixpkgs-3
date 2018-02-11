From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: 2.3.2 -> 2.6
Date: Sun, 11 Feb 2018 07:41:45 +0000
Message-ID: <32799.rc167423910@nixpkgs.nixlore.dev>
In-Reply-To: <32799.patch.d440ffab7d86@nixpkgs.nixlore.dev>
References: <32799@nixpkgs.nixlore.dev> <32799.patch.d440ffab7d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32799#discussion_r167423910
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18489,7 +18489,9 @@ with pkgs;
>      libpng = libpng12;
>    };
>  
> -  mnemosyne = callPackage ../games/mnemosyne { };
> +  mnemosyne = libsForQt5.callPackage ../games/mnemosyne {
> +    inherit (python3Packages) buildPythonApplication pyqt5 matplotlib cherrypy cheroot webob pillow;

Please don't make these kind of changes. They can only cause more work when there are incompatible versions.
