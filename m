From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrcpy: 1.5 -> 1.8
Date: Thu, 28 Mar 2019 15:35:48 +0000
Message-ID: <58490.rc270065575@nixpkgs.nixlore.dev>
In-Reply-To: <58490.patch.1f68bc4b3f9b@nixpkgs.nixlore.dev>
References: <58490@nixpkgs.nixlore.dev> <58490.patch.1f68bc4b3f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58490#discussion_r270065575
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
> @@ -9,33 +9,30 @@
> [...]
>    #   This can happen when running on non-NixOS because then scrcpy seems to have a hard time using the host OpenGL-supporting hardware.
>    #   It would be better to fix the OpenGL problem, but that seems much more intrusive.
> -  #
> -  #   command.c: When copying over the prebuilt binary to mobile, it also copies the permissions of the nix store, and thus it cannot delete normally.
>    postPatch = ''
>      substituteInPlace app/src/screen.c \
>        --replace "SDL_RENDERER_ACCELERATED" "SDL_RENDERER_ACCELERATED || SDL_RENDERER_SOFTWARE"
> -    substituteInPlace app/src/command.c \

https://github.com/Genymobile/scrcpy/commit/39c5e7160567af769d1b333c4b52d2da783d5c90#diff-4145e57d59cfc0921f0a15d1e8351199
