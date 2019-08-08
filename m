From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: Don't run as root
Date: Thu, 08 Aug 2019 20:42:41 +0000
Message-ID: <66338.rc312234062@nixpkgs.nixlore.dev>
In-Reply-To: <66338.patch.397c7d26fcb0@nixpkgs.nixlore.dev>
References: <66338@nixpkgs.nixlore.dev> <66338.patch.397c7d26fcb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66338#discussion_r312234062
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
> @@ -30,15 +30,27 @@ with lib;
>        Version=1.0
>        Type=Application
>        Name=NixOS Manual
> -      Exec=firefox ${config.system.build.manual.manualHTMLIndex}

Just realized that `nixos-manual.desktop` generation isn't needed anymore,
as `nixos-manual` has a desktop item that will intelligently launch the default browser.
