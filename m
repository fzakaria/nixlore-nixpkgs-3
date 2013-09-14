From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fhs-chrootenv: XDG_RUNTIME_DIR needed for pulseaudio
Date: Sat, 14 Sep 2013 11:45:08 +0000
Message-ID: <962.c24443598@nixpkgs.nixlore.dev>
In-Reply-To: <962@nixpkgs.nixlore.dev>
References: <962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/962#issuecomment-24443598
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aristidb The place where you put that environment variable is meant for "inheriting" stuff from the host system.

If you need to set arbitrary environment variables, then there are two options. If they should be general to all generated chroot environments then add them to the profilePkg local variable in pkgs/build-support/build-fhs-chrootenv/default.nix

If an environment variable is application specific, the buildFHSChrootEnv{} function provides the 'profile' parameter that can be used for this. In pkgs/games/steam/chrootenv.nix, I use this to set stuff like the OpenGL driver paths and the location of fontconfig configuration file.
