From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pitivi: fix path to gst-python
Date: Fri, 08 Sep 2017 17:50:39 +0000
Message-ID: <29126.rc137850775@nixpkgs.nixlore.dev>
In-Reply-To: <29126.patch.016b643ccf6b@nixpkgs.nixlore.dev>
References: <29126@nixpkgs.nixlore.dev> <29126.patch.016b643ccf6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29126#discussion_r137850775
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/pitivi/default.nix b/pkgs/applications/video/pitivi/default.nix
> @@ -46,6 +46,8 @@ in stdenv.mkDerivation rec {
>      dbus-python
>    ]);
>  
> +  PYTHONPATH = "${python3Packages.gst-python}/lib/${python3Packages.python.sitePackages}";

I first wondered what this change fixed, but saw that `CONFIGURED_PYTHONPATH` changed within the wrapped python script pick it up, which is part of the meson buildsystem: https://github.com/GNOME/pitivi/blob/master/meson.build#L28
