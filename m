From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: use buildFHSUserEnv
Date: Thu, 21 Jun 2018 10:57:48 +0000
Message-ID: <38767.rc197092015@nixpkgs.nixlore.dev>
In-Reply-To: <38767.patch.2ebfa1e6e805@nixpkgs.nixlore.dev>
References: <38767@nixpkgs.nixlore.dev> <38767.patch.2ebfa1e6e805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38767#discussion_r197092015
X-GitHub-Login: LnL7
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

Why use buildFHSUserEnv instead of patching a few binaries, doesn't this make accessing media way more complicated then it should be?
