From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Tue, 07 Apr 2020 18:49:12 +0000
Message-ID: <84232.rc405035979@nixpkgs.nixlore.dev>
In-Reply-To: <84232.rc403618251@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev> <84232.rc403618251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#discussion_r405035979
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.14/default.nix b/pkgs/development/libraries/qt-5/5.14/default.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +  mirror = "https://download.qt.io";
> +  srcs = import ./srcs.nix { inherit fetchurl; inherit mirror; } // {
> +    # Community port of the now unmaintained upstream qtwebkit.
> +    qtwebkit = {
> +      src = fetchFromGitHub {
> +        owner = "annulen";
> +        repo = "webkit";

According to the repository descriptions https://code.qt.io/cgit/qt/qtwebkit.git/ contains all snapshots, while the repository you mentioned also contains a lot of things that are only necessary for development. I changed it to https://github.com/qt/qtwebkit/ now, because this mirror offers a tarball.
