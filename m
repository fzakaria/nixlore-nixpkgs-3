From: "abus-sh" <abus-sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cogfly: add darwin build
Date: Sat, 14 Nov 2026 00:08:57 +0000
Message-ID: <586565.rc4570100023@nixpkgs.nixlore.dev>
In-Reply-To: <586565.patch.77619a6980b6@nixpkgs.nixlore.dev>
References: <586565@nixpkgs.nixlore.dev> <586565.patch.77619a6980b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586565#discussion_r4570100023
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114000857.YG3-fVw7gASE0qm8s77r3SDLtr4YjwV5OkRQbl2sG8g@z>

> diff --git a/pkgs/by-name/co/cogfly/package.nix b/pkgs/by-name/co/cogfly/package.nix
> @@ -70,14 +72,24 @@ stdenv.mkDerivation (finalAttrs: {
>      cp build/libs/${lib.strings.toSentenceCase finalAttrs.pname}-${finalAttrs.version}.jar $out/bin
>  
>      makeWrapper ${lib.getExe temurin-jre-bin-25} $out/bin/cogfly \
> +      --add-flags "-Xdock:name=Cogfly" \

These two flags break the application on Linux, so they should be optional. Ex.
```
(lib.optionalString stdenv.hostPlatform.isDarwin ''
  --add-flags "-Xdock:name=Cogfly" \
  --add-flags "-Xdock:icon=$out/share/icons/hicolor/128x128/apps/cogfly.png" \
'')
```
