From: "Martchus" <Martchus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 20:04:35 +0000
Message-ID: <65480.rc315878308@nixpkgs.nixlore.dev>
In-Reply-To: <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315878308
X-GitHub-Login: Martchus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20749,6 +20749,17 @@ in
>  
>    syncthing-tray = callPackage ../applications/misc/syncthing-tray { };
>  
> +  syncthingtray-minimal = libsForQt5.callPackage ../applications/misc/syncthingtray { };
> +  syncthingtray = libsForQt5.callPackage ../applications/misc/syncthingtray {
> +    # Could be qt5.qtwebengine as well
> +    webviewProvider = qt5.qtwebkit;

Also here I guess Qt WebEngine is the saner default by nowadays. Qt WebKit was a thing some time ago, then it has been rotten, then revived and I now consider it finally buried. Maybe I should state my recommendations more clearly in the README.
