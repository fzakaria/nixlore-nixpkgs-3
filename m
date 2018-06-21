From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: use buildFHSUserEnv
Date: Thu, 21 Jun 2018 13:27:32 +0000
Message-ID: <38767.rc197131592@nixpkgs.nixlore.dev>
In-Reply-To: <38767.rc197092015@nixpkgs.nixlore.dev>
References: <38767@nixpkgs.nixlore.dev> <38767.rc197092015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38767#discussion_r197131592
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
> @@ -1,81 +1,52 @@
> [...]
> -               "Plex Relay"                     \
> -               "Plex Script Host"               \
> -               "Plex Transcoder"                \
> -               "Plex Tuner Service"             ; do
> -      patchelf --set-interpreter "${glibc.out}/lib/ld-linux-x86-64.so.2" "$out/usr/lib/plexmediaserver/$bin"
> -      patchelf --set-rpath "$out/usr/lib/plexmediaserver" "$out/usr/lib/plexmediaserver/$bin"
> -    done
> +buildFHSUserEnv {

That makes Plex plugins usable.

I believe that FHS containers are better for pre-built binaries than patchelf because that means original binary doesn't have to be refetched on every major rebuild. That's especially important when there are redistribution restrictions on the binary. Also, that allows programs to download additional executables at run time.

Also that doesn't break self-checksumming executables. Generally, this is less prone to break over time.

More importantly, though, is that it seems like a more proper separation of concerns.
