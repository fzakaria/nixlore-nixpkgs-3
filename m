From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-doc-utils: fix build for store paths containing '+' character
Date: Wed, 13 Sep 2017 17:16:27 +0000
Message-ID: <29293.rc138683095@nixpkgs.nixlore.dev>
In-Reply-To: <29293.patch.c66656a18c6e@nixpkgs.nixlore.dev>
References: <29293@nixpkgs.nixlore.dev> <29293.patch.c66656a18c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29293#discussion_r138683095
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/gnome-doc-utils/default.nix b/pkgs/development/tools/documentation/gnome-doc-utils/default.nix
> @@ -10,7 +10,14 @@ python2Packages.buildPythonApplication {
>      sha256 = "19n4x25ndzngaciiyd8dd6s2mf9gv6nv3wv27ggns2smm7zkj1nb";
>    };
>  
> +  buildInputs = [ libxslt pkgconfig ];

Is there a particular reason for not treating `pkgconfig` as native? If it is used during the build, it probably should be native.
