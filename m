From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailnag: use setup.py
Date: Thu, 19 Oct 2017 07:34:38 +0000
Message-ID: <30501.rc145618909@nixpkgs.nixlore.dev>
In-Reply-To: <30501.rc145393924@nixpkgs.nixlore.dev>
References: <30501@nixpkgs.nixlore.dev> <30501.rc145393924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30501#discussion_r145618909
X-GitHub-Login: ghost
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

@FRidh Without these it doesn't work correctly. cc @bkchr @dezgeg https://github.com/nixos/nixpkgs/commit/5b91f125aa58fb0243c8e7a5f9f8c06254490f16
