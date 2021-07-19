From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Mon, 19 Jul 2021 23:19:28 +0000
Message-ID: <81833.rc672694231@nixpkgs.nixlore.dev>
In-Reply-To: <81833.patch.a3df64c8a7bd@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev> <81833.patch.a3df64c8a7bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#discussion_r672694231
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -1,71 +1,39 @@
> [...]
> +      ++ defaultFhsEnvArgs.targetPkgs pkgs ++ extraPkgs pkgs;
>  
> -      export APPDIR=${src}
> -      export APPIMAGE_SILENT_INSTALL=1
> -      cd $APPDIR
> -      exec ./AppRun "$@"
> -    '';
> +    runScript = "appimage-exec.sh -w ${src}";

This needs a `--` to prevent `appimage-exec.sh` from stealing further hyphenated arguments intended for the real executable: #128927
