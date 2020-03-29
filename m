From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge: init at 1.7.1
Date: Sun, 29 Mar 2020 10:09:11 +0000
Message-ID: <82308.rc399775097@nixpkgs.nixlore.dev>
In-Reply-To: <82308.patch.018f0862ba57@nixpkgs.nixlore.dev>
References: <82308@nixpkgs.nixlore.dev> <82308.patch.018f0862ba57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82308#discussion_r399775097
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge/default.nix b/pkgs/applications/audio/surge/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +,cairo, libxkbcommon, libxcb, xcb-util-cursor, xcbutilkeysyms, ncurses, which, getopt
> +,python, gnome3, lato }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "surge";
> +  version = "1.6.6";
> +
> +  src = fetchgit {

Should be `fetchFromGitHub`, or have a comment why that isn't possible :)
