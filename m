From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 17:33:04 +0000
Message-ID: <65480.rc315814855@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc315803847@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc315803847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315814855
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20510,6 +20510,17 @@ in
>  
>    syncthing-tray = callPackage ../applications/misc/syncthing-tray { };
>  
> +  syncthingtray-minimal = libsForQt5.callPackage ../applications/misc/syncthingtray { };

> Also is this package actually different from `syncthing-tray`?

Oh yes it's different. I wonder how come all of these developers implemented these similar applications but I can justify `@Marcthus` since I think his application is the best.

> Do we actually need the minimal version? It will just lead to duplicate builds on hydra.

Personally, I don't have any use in the non minimal version as it includes all of the file browsers' integration and some users (like me) who don't use desktop environments with full fledged file browser don't need this integration compiled.

However, I think that users who do have such a file browser will expect these features to be compiled as well.
