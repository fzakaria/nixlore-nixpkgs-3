From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad: init unstable at version 2017-12-11
Date: Thu, 14 Dec 2017 14:20:42 +0000
Message-ID: <32648.rc156955418@nixpkgs.nixlore.dev>
In-Reply-To: <32648.rc156940160@nixpkgs.nixlore.dev>
References: <32648@nixpkgs.nixlore.dev> <32648.rc156940160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32648#discussion_r156955418
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19017,6 +19017,12 @@ with pkgs;
>      boost = boost160;
>    };
>  
> +  kicad-unstable = callPackage ../applications/science/electronics/kicad/unstable.nix {
> +    wxGTK = wxGTK30;
> +    boost = boost160;
> +    inherit (pythonPackages) wxPython;

Leaving out the `wxGTK = wxGTK30` line makes it default to wxGTK28. Even when using `python.pkgs.callPackage`. Then compiling fails due to finding wxwidgets 2.8.12 and at least 3.0.0 is required.
