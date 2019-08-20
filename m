From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 17:07:34 +0000
Message-ID: <65480.rc315803847@nixpkgs.nixlore.dev>
In-Reply-To: <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315803847
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20510,6 +20510,17 @@ in
>  
>    syncthing-tray = callPackage ../applications/misc/syncthing-tray { };
>  
> +  syncthingtray-minimal = libsForQt5.callPackage ../applications/misc/syncthingtray { };

Do we actually need the minimal version? It will just lead to duplicate builds on hydra.

Also is this package actually different from `syncthing-tray`?
