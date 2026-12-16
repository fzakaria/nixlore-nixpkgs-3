From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-scene-as-transition: use `LINUX_PORTABLE` flag
Date: Wed, 16 Dec 2026 09:03:54 +0000
Message-ID: <603087.rc4943175431@nixpkgs.nixlore.dev>
In-Reply-To: <603087.patch.9d506ba348ca@nixpkgs.nixlore.dev>
References: <603087@nixpkgs.nixlore.dev> <603087.patch.9d506ba348ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603087#discussion_r4943175431
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216090354.P56QRiYTgHZi-LlEu86FeX4NcbwihAHN-tkF0TwFmXo@z>

> diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-scene-as-transition/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-scene-as-transition/package.nix
> @@ -24,9 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ obs-studio ];
>  
> -  postInstall = ''
> -    rm -rf $out/obs-plugins $out/data
> -  '';
> +  cmakeFlags = [
> +    (lib.cmakeBool "LINUX_PORTABLE" false)

Dropping the `postInstall` is enough and we don't actually need this flag, it is currently unused by the new template.

You can confirm by looking at the logs:

> 2026-12-16T08:59:29.3788468Z obs-scene-as-transition>   Manually-specified variables were not used by the project:
> 2026-12-16T08:59:29.3788912Z obs-scene-as-transition> 
> 2026-12-16T08:59:29.3789177Z obs-scene-as-transition>     BUILD_TESTING
> 2026-12-16T08:59:29.3789536Z obs-scene-as-transition>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
> 2026-12-16T08:59:29.3789895Z obs-scene-as-transition>     LINUX_PORTABLE
> 2026-12-16T08:59:29.3790306Z obs-scene-as-transition> 
> 2026-12-16T08:59:29.3790653Z obs-scene-as-transition>
