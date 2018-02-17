From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sayonara: init at 1.0.0-git5-20180115
Date: Sat, 17 Feb 2018 22:57:49 +0000
Message-ID: <35046.rc168935066@nixpkgs.nixlore.dev>
In-Reply-To: <35046.patch.a57a9d65887b@nixpkgs.nixlore.dev>
References: <35046@nixpkgs.nixlore.dev> <35046.patch.a57a9d65887b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35046#discussion_r168935066
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sayonara/default.nix b/pkgs/applications/audio/sayonara/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  # [ 65%] Building CXX object src/Components/Engine/CMakeFiles/say_comp_engine.dir/AbstractPipeline.cpp.o
> +  # /tmp/nix-build-sayonara-player-1.0.0-git5-20180115.drv-0/sayonara-player/src/Components/Engine/AbstractPipeline.cpp:28:32: fatal error: gst/app/gstappsink.h: No such file or directory
> +  #  #include <gst/app/gstappsink.h>
> +  NIX_CFLAGS_COMPILE = "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0";
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"

This is set by default in the cmake setup hook, is it really necessary?
