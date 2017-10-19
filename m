From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailnag: use setup.py
Date: Thu, 19 Oct 2017 13:24:57 +0000
Message-ID: <30501.rc145698020@nixpkgs.nixlore.dev>
In-Reply-To: <30501.rc145393924@nixpkgs.nixlore.dev>
References: <30501@nixpkgs.nixlore.dev> <30501.rc145393924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30501#discussion_r145698020
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailnag/default.nix b/pkgs/applications/networking/mailreaders/mailnag/default.nix
> @@ -31,6 +33,10 @@ pythonPackages.buildPythonApplication rec {
>      pygobject3 dbus-python pyxdg
>    ];
>  
> +  buildPhase = "";
> +
> +  installPhase = "python2 setup.py install --prefix=$out";

Which is an upstream issue https://github.com/pypa/setuptools/issues/130
(Note the name iElectric, that's '@'domenkozar )
