From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tecnoballz: 0.93.1 -> 0.93.1-unstable-2016-05-14, fix build on darwin
Date: Mon, 21 Dec 2026 10:02:31 +0000
Message-ID: <597884.rc4999546739@nixpkgs.nixlore.dev>
In-Reply-To: <597884.patch.0986a8aa8ebe@nixpkgs.nixlore.dev>
References: <597884@nixpkgs.nixlore.dev> <597884.patch.0986a8aa8ebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597884#discussion_r4999546739
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tecnoballz/scores-in-config-dir.patch b/pkgs/by-name/te/tecnoballz/scores-in-config-dir.patch
> @@ -0,0 +1,65 @@
> [...]
> +index ad130a6..5e54a3a 100644
> +--- a/src/configfile.cc
> ++++ b/src/configfile.cc
> +@@ -178,6 +178,17 @@ configfile::get_fullpathname ()
> +       conf_dirname += "/.config/" + CONF_DIR_NAME;
> +     }
> +   conf_filename += conf_dirname + "/" + CONF_FILENAME;
> ++  scores_filename = conf_dirname + "/tecnoballz.hi";

This should really go in the xdg data dir, not the conf dir. Have you tried talking with upstream first?
