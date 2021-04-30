From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add Themix GUI theme designer (a.k.a. Oomox) packages
Date: Fri, 30 Apr 2021 13:36:57 +0000
Message-ID: <87054.rc623883202@nixpkgs.nixlore.dev>
In-Reply-To: <87054.rc623844896@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev> <87054.rc623844896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054#discussion_r623883202
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/themix/theme-oomox/default.nix b/pkgs/applications/misc/themix/theme-oomox/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "themix-theme-oomox";
> +  version = "1.12.r2.g0db28619";
> +
> +  src = fetchFromGitHub {
> +    owner = "themix-project";
> +    repo = "oomox-gtk-theme";
> +    rev = "e0d729510791b4797e80610b73b5beea07673b10";

It's because version 1.12.r2 has some bug fixes for gtk3.20+.
