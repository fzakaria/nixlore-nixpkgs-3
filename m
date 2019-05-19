From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: fixed missing python path
Date: Sun, 19 May 2019 15:33:29 +0000
Message-ID: <61653.rc285385964@nixpkgs.nixlore.dev>
In-Reply-To: <61653.rc285370065@nixpkgs.nixlore.dev>
References: <61653@nixpkgs.nixlore.dev> <61653.rc285370065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61653#discussion_r285385964
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
> @@ -44,6 +44,15 @@ mkDerivation rec {
>      "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
>    ];
>  
> +  postInstall = ''
> +    mkdir -p $out/${python3Packages.python.sitePackages}
> +    ln -s ${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/ $out/${python3Packages.python.sitePackages}/PyQt5
> +    export PYTHONPATH=$PYTHONPATH:$out/${python3Packages.python.sitePackages}

Some of the Qt stuff is a bit risky around mixing of active versions on one system IIRC, but I can only guess it could be related to the crashes.  I get some QML errors when I don't "install" Krita (via nix-env or systemPackages etc.), but I think that's how it is with our QML so far.
