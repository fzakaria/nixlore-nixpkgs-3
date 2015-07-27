From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam broken with radeon (foss) drivers
Date: Mon, 27 Jul 2015 20:46:58 +0000
Message-ID: <9003.c125337676@nixpkgs.nixlore.dev>
In-Reply-To: <9003@nixpkgs.nixlore.dev>
References: <9003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9003#issuecomment-125337676
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@geerds 
Please try adding `export LIBGL_DEBUG=verbose` to the profile variable in your version of pkgs/games/steam/chrootenv.nix (directly beyond the ugly pulseaudio workaround). This should give us more detailed information about which (radeon) libraries are used and loaded by opengl.
