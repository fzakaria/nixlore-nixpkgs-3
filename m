From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Sun, 25 Aug 2019 10:30:50 +0000
Message-ID: <67357.rc317391748@nixpkgs.nixlore.dev>
In-Reply-To: <67357.rc317391151@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.rc317391151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317391748
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +serialdv,
> +stdenv,
> +wrapQtAppsHook,
> +}:
> +
> +let
> +
> +  codec2 = pkgs.codec2.overrideAttrs (old: {

You can't do that or it does an infinite recursion and won't build ^
