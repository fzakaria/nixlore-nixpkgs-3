From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-mpv: 0.13 -> 0.16
Date: Sun, 16 Jun 2019 01:39:25 +0000
Message-ID: <63179.rc294064406@nixpkgs.nixlore.dev>
In-Reply-To: <63179.rc294064343@nixpkgs.nixlore.dev>
References: <63179@nixpkgs.nixlore.dev> <63179.rc294064343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63179#discussion_r294064406
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-mpv/default.nix b/pkgs/applications/video/gnome-mpv/default.nix
> @@ -4,22 +4,25 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "gnome-mpv";
> -    repo = "gnome-mpv";
> -    rev = "0d73b33d60050fd32bf8fae77d831548970a0b69"; # upstream forgot to update appdata
> -    # rev = "v${version}";
> -    sha256 = "1cjhw3kz163iwj2japhnv354i1lr112xyyfkxw82cwy2554cfim4";
> +    owner = pname;

I debated on renaming the whole package actually. On the website it's mentioned that they've renamed, but for now the binary is still called `gnome-mpv` and in the [release notes for 0.16](https://github.com/celluloid-player/celluloid/releases) it says:

> From the next release onwards GNOME MPV will be renamed to Celluloid. The repository will be moved to https://github.com/celluloid-player/celluloid.

So it seems like it's still gnome-mpv, at least somewhat officially. But I don't mind too much if you want to use the new repo. Thoughts?
