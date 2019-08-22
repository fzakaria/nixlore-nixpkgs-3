From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Thu, 22 Aug 2019 20:15:24 +0000
Message-ID: <65480.rc316866169@nixpkgs.nixlore.dev>
In-Reply-To: <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r316866169
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20749,6 +20749,15 @@ in
>  
>    syncthing-tray = callPackage ../applications/misc/syncthing-tray { };
>  
> +  syncthingtray-minimal = libsForQt5.callPackage ../applications/misc/syncthingtray { };
> +  syncthingtray = libsForQt5.callPackage ../applications/misc/syncthingtray {

I'd expect `synthingtray` to refer to the default configuration of `synthingtray`. This may be confusing if a user looks at the expression and wonders why the flags are set differently. Better to set the appropriate defaults in the expression and override them in  `synthingtray-minimal` (whose name indicates that it deviates from the default configuration).
