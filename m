From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Kitty wrapper on MacOS
Date: Mon, 13 May 2019 01:51:16 +0000
Message-ID: <61369.rc283168751@nixpkgs.nixlore.dev>
In-Reply-To: <61369.rc283168631@nixpkgs.nixlore.dev>
References: <61369@nixpkgs.nixlore.dev> <61369.rc283168631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61369#discussion_r283168751
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -68,6 +68,7 @@ buildPythonApplication rec {
>      })
>    ] ++ stdenv.lib.optionals stdenv.isDarwin [
>      ./macos-10.11.patch
> +    ./macos-symlink.patch

https://github.com/kovidgoyal/kitty/commit/bdeec612667f6976109247fe1750b10dda9c24c0.patch
