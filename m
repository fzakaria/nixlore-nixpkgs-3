From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Thu, 01 Aug 2019 02:46:49 +0000
Message-ID: <65480.rc309504755@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc308495724@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc308495724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r309504755
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ++ lib.optional enableKioPlugin kio
> +    ++ lib.optional enablePlasmoid extra-cmake-modules
> +    ++ lib.optional enablePlasmoid plasma-framework
> +  ;
> +
> +  nativeBuildInputs = [ cmake qttools ];
> +
> +  cmakeFlags = [

I just meant the empty list. I probably would have written this as either
```
cmakeFlags =
  lib.optional (enablePlasmoid == false) "-DNO_PLASMOID=ON" ++
  lib.optional (enableKioPlugin == false) "-DNO_FILE_ITEM_ACTION_PLUGIN=ON" ++
  lib.optional systemdSupport "-DSYSTEMD_SUPPORT=ON"
;
```
or
```
cmakeFlags = lib.optional (enablePlasmoid == false) "-DNO_PLASMOID=ON"
  ++ lib.optional (enableKioPlugin == false) "-DNO_FILE_ITEM_ACTION_PLUGIN=ON"
  ++ lib.optional systemdSupport "-DSYSTEMD_SUPPORT=ON"
;
```
but what you have works too.
