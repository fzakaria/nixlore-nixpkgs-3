From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmix: init at 16.12.1
Date: Wed, 01 Feb 2017 01:03:23 +0000
Message-ID: <22324.rc98809693@nixpkgs.nixlore.dev>
In-Reply-To: <22324.patch.c1250e96f3cc@nixpkgs.nixlore.dev>
References: <22324@nixpkgs.nixlore.dev> <22324.patch.c1250e96f3cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22324#discussion_r98809693
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/kde-5/applications/kmix.nix b/pkgs/desktops/kde-5/applications/kmix.nix
> @@ -0,0 +1,30 @@
> [...]
> +    kdeApp {
> +      name = "kmix";
> +      meta = {
> +        license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
> +        #maintainers = [ lib.maintainers.ttuegel ];
> +      };
> +      nativeBuildInputs = [ ecm kdoctools ];
> +      buildInputs = with pkgs; [ libpulseaudio alsaLib ];

After changing it above, you can get rid of ``with pkgs; ```
