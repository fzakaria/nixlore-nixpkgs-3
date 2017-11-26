From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnome-mpv:_0.9_=E2=86=92_0.13?=
Date: Sun, 26 Nov 2017 01:28:17 +0000
Message-ID: <32058.rc153057691@nixpkgs.nixlore.dev>
In-Reply-To: <32058.rc153057510@nixpkgs.nixlore.dev>
References: <32058@nixpkgs.nixlore.dev> <32058.rc153057510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32058#discussion_r153057691
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-mpv/default.nix b/pkgs/applications/video/gnome-mpv/default.nix
> @@ -1,25 +1,30 @@
> [...]
> -    sha256 = "06pgxl6f3kkgxv8nlmyl7gy3pg55sqf8vgr8m6426mlpm4p3qdn0";
> -    url = "https://github.com/gnome-mpv/gnome-mpv/releases/download/v${version}/${name}.tar.xz";
> +  src = fetchFromGitHub {
> +    owner = "gnome-mpv";
> +    repo = "gnome-mpv";
> +    rev = "v${version}";
> +    sha256 = "0ismh56k0alzplhpimzb2wlhj0bgqiw4hsqrz917vdgly1959ghg";
>    };

Fixed by using the daughter commit, that fixes the appdata – the patch does not make sense.
