From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update mpv and add support for vaapi
Date: Fri, 15 Aug 2014 05:06:30 +0000
Message-ID: <3602.c52274847@nixpkgs.nixlore.dev>
In-Reply-To: <3602@nixpkgs.nixlore.dev>
References: <3602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3602#issuecomment-52274847
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not merge this yet!
Found a hole in my previously written comment. you just have to set vaapiDrivers in configuration.nix to incude pkgs.vaapiIntel, the key was to use mpv with `--hwdec=vaapi` and `--vo=vaapi`

still do not know why the build process died with `--enable-vaapi` and with no package `libva`, if it works with `config.mpv.vaapiSupport = false;`. Well possibly works because of this line which is set  https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L86
Found it a bit late. Will fix the pull request to upgrade mpv to version 0.5.0 only
