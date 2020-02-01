From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw-tes3mp: fix build
Date: Sat, 01 Feb 2020 11:34:04 +0000
Message-ID: <78312.rc373775184@nixpkgs.nixlore.dev>
In-Reply-To: <78312.rc373774885@nixpkgs.nixlore.dev>
References: <78312@nixpkgs.nixlore.dev> <78312.rc373774885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78312#discussion_r373775184
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/tes3mp.nix b/pkgs/games/openmw/tes3mp.nix
> @@ -71,7 +71,7 @@ in openmw.overrideAttrs (oldAttrs: rec {
>      description = "Multiplayer for TES3:Morrowind based on OpenMW";
>      homepage = https://tes3mp.com/;
>      license = licenses.gpl3;
> -    platforms = platforms.linux;
> +    platforms = [ "x86_64-linux" "i686-linux" ];

@lheckemann Yes it is. This software uses sys/io.h
