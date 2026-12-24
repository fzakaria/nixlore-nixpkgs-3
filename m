From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photon-geocoder: init at 1.1.0
Date: Thu, 24 Dec 2026 15:48:47 +0000
Message-ID: <520015.rc5047927267@nixpkgs.nixlore.dev>
In-Reply-To: <520015.rc3246178389@nixpkgs.nixlore.dev>
References: <520015@nixpkgs.nixlore.dev> <520015.rc3246178389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520015#discussion_r5047927267
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photon-geocoder/package.nix b/pkgs/by-name/ph/photon-geocoder/package.nix
> @@ -0,0 +1,73 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  gradle,
> +  makeWrapper,
> +  jre,
> +  javaOpts ? "-Xms16g -Xmx16g",

There is some precedent for the environment variable:

https://github.com/NixOS/nixpkgs/blob/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6/pkgs/by-name/ha/halo/package.nix#L53-L58

I sort of like the idea of a hybrid, i.e.:

```
makeWrapper ${lib.getExe jre} $out/bin/photon \
  --set-default JAVA_OPTS ${lib.escapeShellArg javaOpts} \
  --add-flags "\$JAVA_OPTS -jar $out/share/photon/${jarName}"
```

which structures the wrapper like:

```bash
export JAVA_OPTS=${JAVA_OPTS-'-Xms16g -Xmx16g'}
exec java $JAVA_OPTS -jar photon-1.3.0.jar "$@"
```
