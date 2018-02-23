From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: add build number
Date: Fri, 23 Feb 2018 20:40:59 +0000
Message-ID: <35422.rc170362240@nixpkgs.nixlore.dev>
In-Reply-To: <35422.patch.ac782ae4e01a@nixpkgs.nixlore.dev>
References: <35422@nixpkgs.nixlore.dev> <35422.patch.ac782ae4e01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35422#discussion_r170362240
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -21,10 +21,12 @@ buildGoPackage rec {
> [...]
>      runHook preBuild
>      cd go/src/${goPackagePath}/cmd/platform
> -    go install
> +    go install ${buildFlags}
>      runHook postBuild
>    '';
>  
> +  buildFlags = "-ldflags \"-X '${goPackagePath}/model.BuildNumber=nixpkgs-${version}'\"";

Could you please move `buildFlags` up into a `let` expression? This is not needed in the build environment. :)
