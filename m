From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmc-mpris: init at 2019-04-12
Date: Tue, 23 Jul 2019 19:49:39 +0000
Message-ID: <64891.rc306501728@nixpkgs.nixlore.dev>
In-Reply-To: <64891.rc306179385@nixpkgs.nixlore.dev>
References: <64891@nixpkgs.nixlore.dev> <64891.rc306179385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64891#discussion_r306501728
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/web-media-controller/default.nix b/pkgs/applications/misc/web-media-controller/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ glib pcre json-glib ];
> +  # Without these, the build fails because cmake tries to create files in /etc/
> +  # These files are meant for the web extensions' native messaging host configuration.
> +  # upstream: https://github.com/f1u77y/wmc-mpris/blob/master/me.f1u77y.web_media_controller.firefox.json
> +  # Nix users will have to create these files by themselves.
> +  cmakeFlags = [
> +    "-DENABLE_CHROMIUM=Off"

Huh, it would be nice if upstream used https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html so we didn't have to do this.

Since it's literally coping a file to a directory, how about just doing what the `CMakeLists.txt` should be doing in `postInstall`?
