From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Zathura on Darwin
Date: Sat, 11 May 2019 20:45:15 +0000
Message-ID: <61295.rc283110964@nixpkgs.nixlore.dev>
In-Reply-To: <61295.patch.4afa4cda632d@nixpkgs.nixlore.dev>
References: <61295@nixpkgs.nixlore.dev> <61295.patch.4afa4cda632d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61295#discussion_r283110964
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/default.nix b/pkgs/applications/misc/zathura/default.nix
> @@ -1,5 +1,5 @@
>  { config, pkgs
> -, useMupdf ? config.zathura.useMupdf or true
> +, useMupdf ? config.zathura.useMupdf or (!pkgs.stdenv.isDarwin)

Maybe make a comment that mupdf plugin is broken on darwin because it can't load a symbol at runtime (I guess from openjpeg?).
