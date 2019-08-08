From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add GNOME3 ISO, Don't run graphical installer ISOs as root
Date: Thu, 08 Aug 2019 07:53:28 +0000
Message-ID: <66313.rc311899460@nixpkgs.nixlore.dev>
In-Reply-To: <66313.patch.64b666a7645b@nixpkgs.nixlore.dev>
References: <66313@nixpkgs.nixlore.dev> <66313.patch.64b666a7645b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66313#discussion_r311899460
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
> @@ -30,15 +30,27 @@ with lib;
>        Version=1.0
>        Type=Application
>        Name=NixOS Manual
> -      Exec=firefox ${config.system.build.manual.manualHTMLIndex}
> +      Exec=firefox ${config.system.build.manual.manual}/share/doc/nixos/index.html

Did the `manualHTMLIndex` variant not work?

Thought on the side: maybe this should be extracted into the nixos manual module…
