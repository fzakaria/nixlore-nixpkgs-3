From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firefox add support for native wayland backend
Date: Sun, 03 Feb 2019 11:28:01 +0000
Message-ID: <55119.rc253298010@nixpkgs.nixlore.dev>
In-Reply-To: <55119.rc253297878@nixpkgs.nixlore.dev>
References: <55119@nixpkgs.nixlore.dev> <55119.rc253297878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55119#discussion_r253298010
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17164,6 +17164,7 @@ with pkgs;
>    icecat-unwrapped = firefoxPackages.icecat;
>  
>    firefox = wrapFirefox firefox-unwrapped { };
> +  firefox-wayland = wrapFirefox firefox-unwrapped { gdkWayland = true; };

The problem is that you can spawn firefox from an XWayland window within a wayland session (e.g. sway) and then firefox also defaults to using XWayland. By setting the desired backend explicitly you can workaround that issue. Most distributions (AFIK fedora & ubuntu) ship a shim package for the very same purpose.
