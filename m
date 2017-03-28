From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 2bwm: init at 0.2
Date: Tue, 28 Mar 2017 23:11:15 +0000
Message-ID: <24410.rc108559554@nixpkgs.nixlore.dev>
In-Reply-To: <24410.patch.09d0b828054e@nixpkgs.nixlore.dev>
References: <24410@nixpkgs.nixlore.dev> <24410.patch.09d0b828054e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24410#discussion_r108559554
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/2bwm/default.nix b/pkgs/applications/window-managers/2bwm/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  # Allow users set their own list of patches
> +  inherit patches;
> +
> +  buildInputs = [ libxcb xcbutilkeysyms xcbutilwm libX11 xcbutil xcbutilxrm ];
> +
> +  installPhase = "make install DESTDIR=$out PREFIX=\"\"";
> +
> +  meta = with stdenv.lib; {

No need of using stdenv.lib in fields below meta since you did meta = with stdenv.lib; {
