From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3pystatus: 3.35 -> unstable
Date: Sat, 14 Apr 2018 10:14:20 +0000
Message-ID: <38738.rc181548256@nixpkgs.nixlore.dev>
In-Reply-To: <38738.patch.493ef304a059@nixpkgs.nixlore.dev>
References: <38738@nixpkgs.nixlore.dev> <38738.patch.493ef304a059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38738#discussion_r181548256
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/pystatus.nix b/pkgs/applications/window-managers/i3/pystatus.nix
> @@ -20,7 +20,8 @@ python3Packages.buildPythonApplication rec {
>  
>    libpulseaudioPath = stdenv.lib.makeLibraryPath [ libpulseaudio ];
>    ldWrapperSuffix = "--suffix LD_LIBRARY_PATH : \"${libpulseaudioPath}\"";
> -  makeWrapperArgs = [ ldWrapperSuffix ]; # libpulseaudio.so is loaded manually
> +  # LC_TIME != C results in locale.Error: unsupported locale setting
> +  makeWrapperArgs = [ "--set LC_TIME C" ldWrapperSuffix ]; # libpulseaudio.so is loaded manually

at least now it should work for everyone.
