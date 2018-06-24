From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: use buildFHSUserEnv
Date: Sun, 24 Jun 2018 13:52:20 +0000
Message-ID: <38767.rc197640689@nixpkgs.nixlore.dev>
In-Reply-To: <38767.rc197092015@nixpkgs.nixlore.dev>
References: <38767@nixpkgs.nixlore.dev> <38767.rc197092015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38767#discussion_r197640689
X-GitHub-Login: mkaito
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

Because you can't patch binaries that Plex downloads at runtime.
