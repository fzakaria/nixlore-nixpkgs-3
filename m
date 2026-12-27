From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jellyfin-mpv-shim: support darwin
Date: Sun, 27 Dec 2026 05:54:16 +0000
Message-ID: <604033.rc5064763137@nixpkgs.nixlore.dev>
In-Reply-To: <604033.patch.a819bc9ea5ac@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev> <604033.patch.a819bc9ea5ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033#discussion_r5064763137
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227055416.7giQtaBHAxt1LzW9ABuDbO35_p9-pEcXhz-75wU4nlI@z>

> diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
> @@ -69,7 +87,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>    ];
>  
>    # needed for pystray to access appindicator using GI
> -  preFixup = ''
> +  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>    '';
>    dontWrapGApps = true;

```suggestion
  dontWrapGApps = stdenv.hostPlatform.isLinux;
```
This is only read by `wrapGAppsHook3`.
