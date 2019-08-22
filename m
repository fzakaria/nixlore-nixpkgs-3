From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Thu, 22 Aug 2019 05:39:55 +0000
Message-ID: <65480.rc316503473@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc315877739@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc315877739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r316503473
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20749,6 +20749,17 @@ in
> [...]
>    syncthing-tray = callPackage ../applications/misc/syncthing-tray { };
>  
> +  syncthingtray-minimal = libsForQt5.callPackage ../applications/misc/syncthingtray { };
> +  syncthingtray = libsForQt5.callPackage ../applications/misc/syncthingtray {
> +    # Could be qt5.qtwebengine as well
> +    webviewProvider = qt5.qtwebkit;
> +    # Could be qt5.qtdeclarative as well
> +    jsProvider = qt5.qtscript;

I've defaulted to `qtwebengine` and `qtdeclarative`.
