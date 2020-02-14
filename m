From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update and add some Octoprint plugins
Date: Fri, 14 Feb 2020 20:55:49 +0000
Message-ID: <80057.rc379640557@nixpkgs.nixlore.dev>
In-Reply-To: <80057.rc379546224@nixpkgs.nixlore.dev>
References: <80057@nixpkgs.nixlore.dev> <80057.rc379546224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80057#discussion_r379640557
X-GitHub-Login: WhittlesJr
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

They added these lines because of this issue:
https://github.com/eyal0/OctoPrint-PrintTimeGenius/issues/176

However, in our environment, "logging" isn't a package and thus can't be found, so it breaks the build. (It's in the Python standard library.) I don't think that removing these lines actually disables logging, I think it just removes its requirement as a plugin.
