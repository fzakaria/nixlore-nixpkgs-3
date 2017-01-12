From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sayonara player: init at 0.9.3
Date: Thu, 12 Jan 2017 17:53:21 +0000
Message-ID: <19509.rc95846829@nixpkgs.nixlore.dev>
In-Reply-To: <19509.patch.a2c8ac8a16b6@nixpkgs.nixlore.dev>
References: <19509@nixpkgs.nixlore.dev> <19509.patch.a2c8ac8a16b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19509#discussion_r95846829
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sayonara/default.nix b/pkgs/applications/audio/sayonara/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +   # TODO: alert upstream developers about it
> +   preBuild = ''
> +     sed -i -e 's|/var/empty/share|$out/share|' src/GUI/Resources/Icons/cmake_install.cmake
> +   '';
> +
> +   meta = with stdenv.lib;{
> +    homapege = "https://sayonara-player.com/";

Nitpick: You don't need quotes around URLs.
