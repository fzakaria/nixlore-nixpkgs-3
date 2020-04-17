From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colobot: init at 0.1.12-alpha
Date: Fri, 17 Apr 2020 18:07:40 +0000
Message-ID: <85419.rc410387588@nixpkgs.nixlore.dev>
In-Reply-To: <85419.patch.854920d7878c@nixpkgs.nixlore.dev>
References: <85419@nixpkgs.nixlore.dev> <85419.patch.854920d7878c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85419#discussion_r410387588
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/colobot/default.nix b/pkgs/games/colobot/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +   sed -irn 's:\(\''${CMAKE_INSTALL_PREFIX}/share\)/games/colobot:\1/colobot:' \
> +            CMakeLists.txt
> +
> +   # The installation process attempts to use wget to download music files
> +   # from https://colobot.info. To get around this, we remove the wget check
> +   # and instead populate the music directory ourselves:
> +
> +   sed -irn 's:find_program\(WGET wget\)::' \

It would be nice if upstream could make wget optional. Or switch to [`file(DOWNLOAD …)`](https://cmake.org/cmake/help/latest/command/file.html) command.
