From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update and add some Octoprint plugins
Date: Fri, 14 Feb 2020 17:10:29 +0000
Message-ID: <80057.rc379546224@nixpkgs.nixlore.dev>
In-Reply-To: <80057.patch.dba13a032ceb@nixpkgs.nixlore.dev>
References: <80057@nixpkgs.nixlore.dev> <80057.patch.dba13a032ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80057#discussion_r379546224
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/printtimegenius-logging.patch b/pkgs/applications/misc/octoprint/printtimegenius-logging.patch
> @@ -0,0 +1,17 @@
> [...]
> ++++ b/setup.py
> +@@ -35,9 +35,9 @@ plugin_license = "AGPLv3"
> + # Any additional requirements besides OctoPrint should be listed here
> + # For now, require the working release, which is only 1.3.9rc1.
> + plugin_requires = ["OctoPrint>=1.3.9rc1", "psutil", "sarge"]
> +-from sys import version_info
> +-if version_info[0] < 3:
> +-    plugin_requires.append("logging")

Why do we need to disable the `logging` package?
