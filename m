From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pitivi: fix path to gst-python
Date: Fri, 08 Sep 2017 18:56:13 +0000
Message-ID: <29126.rc137865654@nixpkgs.nixlore.dev>
In-Reply-To: <29126.rc137850775@nixpkgs.nixlore.dev>
References: <29126@nixpkgs.nixlore.dev> <29126.rc137850775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29126#discussion_r137865654
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/pitivi/default.nix b/pkgs/applications/video/pitivi/default.nix
> @@ -46,6 +46,8 @@ in stdenv.mkDerivation rec {
>      dbus-python
>    ]);
>  
> +  PYTHONPATH = "${python3Packages.gst-python}/lib/${python3Packages.python.sitePackages}";

@FRidh Yeah, it does. I've been looking a bit at that as well and hope to fix it. My first fix attempt didn't work so I did Pitivi instead since that's what I wanted in the first place :-)

I'll continue looking at gst-python…
