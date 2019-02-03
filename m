From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firefox add support for native wayland backend
Date: Sun, 03 Feb 2019 11:22:59 +0000
Message-ID: <55119.rc253297878@nixpkgs.nixlore.dev>
In-Reply-To: <55119.patch.7eaef48e5a2e@nixpkgs.nixlore.dev>
References: <55119@nixpkgs.nixlore.dev> <55119.patch.7eaef48e5a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55119#discussion_r253297878
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17164,6 +17164,7 @@ with pkgs;
>    icecat-unwrapped = firefoxPackages.icecat;
>  
>    firefox = wrapFirefox firefox-unwrapped { };
> +  firefox-wayland = wrapFirefox firefox-unwrapped { gdkWayland = true; };

Why not set the default for `gdkWayland` to true and remove this separate package? Or is Wayland version incompatible with X11 desktops?
