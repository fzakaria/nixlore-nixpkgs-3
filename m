From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra.xf86videodummy: init at 0.3.8
Date: Sun, 09 Sep 2018 16:55:24 +0000
Message-ID: <43562.rc216162587@nixpkgs.nixlore.dev>
In-Reply-To: <43562.r153586545@nixpkgs.nixlore.dev>
References: <43562@nixpkgs.nixlore.dev> <43562.r153586545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43562#discussion_r216162587
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19527,6 +19527,8 @@ with pkgs;
>  
>    xpra = callPackage ../tools/X11/xpra { };
>    libfakeXinerama = callPackage ../tools/X11/xpra/libfakeXinerama.nix { };
> +  xpraVideoDummy = callPackage ../tools/X11/xpra/xf86-video-dummy { };

Does this need to be top-level and under `xpra`? If it needs to be top-level the attrpath should match the package name, so it should be `xpra-xf86-video-dummy`.
