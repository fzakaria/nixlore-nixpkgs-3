From: "wesnel" <wesnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colobot: init at 0.1.12-alpha
Date: Sat, 18 Apr 2020 10:46:45 +0000
Message-ID: <85419.rc410681559@nixpkgs.nixlore.dev>
In-Reply-To: <85419.rc410356683@nixpkgs.nixlore.dev>
References: <85419@nixpkgs.nixlore.dev> <85419.rc410356683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85419#discussion_r410681559
X-GitHub-Login: wesnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/colobot/default.nix b/pkgs/games/colobot/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +      "https://colobot.info/files/music/colobot-music_ogg_${version}.tar.gz";
> +    sha256 = "1s86cd36rwkff329mb1ay1wi5qqyi35564ppgr3f4qqz9wj9vs2m";
> +  };
> +
> +  postPatch = ''
> +   # Fixing some directories:
> +
> +   sed -irn 's:\(\''${CMAKE_INSTALL_PREFIX}\)/games:\1/bin:' \

That flag seems to work nicely. Good suggestion.
