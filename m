From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoipupdate: Init at 4.1.5
Date: Mon, 18 Nov 2019 02:54:55 +0000
Message-ID: <73578.rc347185536@nixpkgs.nixlore.dev>
In-Reply-To: <73578.patch.bc7f7cd1b52a@nixpkgs.nixlore.dev>
References: <73578@nixpkgs.nixlore.dev> <73578.patch.bc7f7cd1b52a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73578#discussion_r347185536
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/geoipupdate/default.nix b/pkgs/applications/misc/geoipupdate/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  modSha256 = "0mk6zp6byq3jc6wipx53bg5igry114klq5w8isc0z6r63zjsk6f6";
> +
> +  meta = with stdenv.lib; {
> +    description = "Automatic GeoIP database updater";
> +    license = with licenses; [ asl20 ];
> +    platforms = platforms.all;

This line is not needed:
https://github.com/NixOS/nixpkgs/blob/74edb58ad19225222a72c14bb37f3b42e5f0a344/pkgs/development/go-modules/generic/default.nix#L200-L201
