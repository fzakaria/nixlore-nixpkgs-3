From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] improve obs-v4l2sink
Date: Wed, 22 Apr 2020 13:03:36 +0000
Message-ID: <85690.rc412962782@nixpkgs.nixlore.dev>
In-Reply-To: <85690.rc412954111@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev> <85690.rc412954111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690#discussion_r412962782
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/v4l2sink.nix b/pkgs/applications/video/obs-studio/v4l2sink.nix
> @@ -1,42 +1,49 @@
> [...]
> -  nativeBuildInputs = [ cmake pkgconfig wrapQtAppsHook ];
> -  buildInputs = [ obs-studio ];
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ qt5.qtbase.dev obs-studio ];
>  
>    patches = [
> -    ./0001-find-ObsPluginHelpers.cmake-in-the-obs-src.patch
> +    ./fix-v4l2device_close-segfault.patch

The compile error results in a segfault (if you look at the related issues on the issue tracker).
I've personally had issues with non-deterministic patch/diff output from GitHub (changing hashes). Is it OK if we keep it as a vendored patch since the next version is probably going to include it anyway?
