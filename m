From: "renatoGarcia" <renatoGarcia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakemake: init at 5.2.2
Date: Fri, 31 Aug 2018 15:55:48 +0000
Message-ID: <45828.rc214399534@nixpkgs.nixlore.dev>
In-Reply-To: <45828.rc214238888@nixpkgs.nixlore.dev>
References: <45828@nixpkgs.nixlore.dev> <45828.rc214238888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45828#discussion_r214399534
X-GitHub-Login: renatoGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/snakemake/default.nix b/pkgs/applications/science/misc/snakemake/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, fetchurl, python3Packages }:

Yes, Snakemake [requires python >= 3.5](https://bitbucket.org/snakemake/snakemake/src/4e41054b509aa0a0913c708e859b50833aa08769/setup.py?at=v5.2.2&fileviewer=file-view-default#setup.py-12).
However, it's makes sense set the python version at `top-level/all-packages.nix`. Done.
