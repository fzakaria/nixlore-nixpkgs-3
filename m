From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pitivi: fix path to gst-python
Date: Fri, 08 Sep 2017 19:02:28 +0000
Message-ID: <29126.rc137866878@nixpkgs.nixlore.dev>
In-Reply-To: <29126.rc137850775@nixpkgs.nixlore.dev>
References: <29126@nixpkgs.nixlore.dev> <29126.rc137850775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29126#discussion_r137866878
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

I swear that was the "first fix attempt" I mentioned and it didn't work. But now I tried it again and it worked!

💩

I'll make a PR for gst-python with the corrected output path…
