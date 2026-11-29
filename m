From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] resources: add patch for improved cgroup detection regex
Date: Sun, 29 Nov 2026 14:48:52 +0000
Message-ID: <584860.rc4731850563@nixpkgs.nixlore.dev>
In-Reply-To: <584860.patch.b8247e3b34f2@nixpkgs.nixlore.dev>
References: <584860@nixpkgs.nixlore.dev> <584860.patch.b8247e3b34f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584860#discussion_r4731850563
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129144852.S7D_O-zgW76REhuQFZNbnwNAK9e1xT7-6LSoc5-J4fQ@z>

> diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
> @@ -74,6 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
>      updateScript = nix-update-script { };
>    };
>  
> +  patches = [
> +    ./fix-cgroup-detection.patch

Add a link to https://gitlab.gnome.org/GNOME/Incubator/resources/-/merge_requests/719 or use fetchpatch2
