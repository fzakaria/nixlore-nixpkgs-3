From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Sun, 13 Jan 2019 19:11:42 +0000
Message-ID: <53782.rc247358811@nixpkgs.nixlore.dev>
In-Reply-To: <53782.rc247324317@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.rc247324317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r247358811
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/google-music-scripts/default.nix b/pkgs/tools/audio/google-music-scripts/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, python3, substituteAll, locale }:
> +
> +let
> +  click6 = python3.pkgs.click.overridePythonAttrs (oldAttrs: rec {

I realized that just by bumping the version number click 7 works fine, so I'll use a patch for that and submit it upstream.
