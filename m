From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sayonara: init at 1.0.0-git5-20180115
Date: Fri, 16 Feb 2018 23:57:48 +0000
Message-ID: <35046.rc168898973@nixpkgs.nixlore.dev>
In-Reply-To: <35046.rc168848353@nixpkgs.nixlore.dev>
References: <35046@nixpkgs.nixlore.dev> <35046.rc168848353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35046#discussion_r168898973
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sayonara/default.nix b/pkgs/applications/audio/sayonara/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  #  #include <gst/app/gstappsink.h>
> +  NIX_CFLAGS_COMPILE = "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0";
> +
> +  configurePhase = ''
> +    mkdir build
> +    cd build
> +    runHook preConfigure
> +    cmake .. \

as in `cmakeFlags = [ ... ];` & relying on the standard configure phase definition (potentially using `preConfigure` to create & enter `build`.
