From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-mpv: 0.13 -> 0.16
Date: Sun, 16 Jun 2019 01:43:39 +0000
Message-ID: <63179.rc294064454@nixpkgs.nixlore.dev>
In-Reply-To: <63179.rc294064343@nixpkgs.nixlore.dev>
References: <63179@nixpkgs.nixlore.dev> <63179.rc294064343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63179#discussion_r294064454
X-GitHub-Login: jtojnar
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

Yeah, 0.16 is still gnome-mpv, 0.17 (or whatever the next version is going to be) will be celluloid. So I would keep the package name and attribute for now.

Using `pname` here will not work once we change it to celluloid, since the owner and repo are different. Changing the attributes to "celluloid-player" & "celluloid" will work now and after the rename as well.
