From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: use qt5's mkDerivation
Date: Mon, 24 Feb 2020 23:31:11 +0000
Message-ID: <80982.rc383576408@nixpkgs.nixlore.dev>
In-Reply-To: <80982.patch.a8eba26d2c04@nixpkgs.nixlore.dev>
References: <80982@nixpkgs.nixlore.dev> <80982.patch.a8eba26d2c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80982#discussion_r383576408
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qview/default.nix b/pkgs/applications/graphics/qview/default.nix
> @@ -1,18 +1,27 @@
> [...]
>      rev = version;
>      sha256 = "15a91bs3wcqhgf76wzigbn10hayg628j84pq4j2vaxar94ak0vk7";
>    };
> +
>    nativeBuildInputs = [ qmake ];
> +
> +  buildInputs = [
> +    qtbase

Doesn't make much difference, but why not have this on one line, like the above `nativeBuildInputs`?
