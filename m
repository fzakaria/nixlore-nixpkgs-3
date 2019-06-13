From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Thu, 13 Jun 2019 19:52:32 +0000
Message-ID: <56199.rc293550188@nixpkgs.nixlore.dev>
In-Reply-To: <56199.rc293544658@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev> <56199.rc293544658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#discussion_r293550188
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -26,23 +26,27 @@
>  
>  with stdenv.lib;
>  
> +if ! elem stdenv.hostPlatform.system platforms.mesaPlatforms then

Oh, sorry looks like I was comparing the changes with the master branch instead of staging during the rebase.
