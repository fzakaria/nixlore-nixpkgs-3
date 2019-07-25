From: "f1u77y" <f1u77y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmc-mpris: init at 2019-04-12
Date: Thu, 25 Jul 2019 10:11:12 +0000
Message-ID: <64891.rc307219486@nixpkgs.nixlore.dev>
In-Reply-To: <64891.rc306179385@nixpkgs.nixlore.dev>
References: <64891@nixpkgs.nixlore.dev> <64891.rc306179385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64891#discussion_r307219486
X-GitHub-Login: f1u77y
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

Could you help me a bit with migrating to GNUInstallDirs? AFAICU I should use `CMAKE_INSTALL_FULL_SYSCONFDIR` instead of `/etc` and `CMAKE_INSTALL_FULL_LIBDIR` instead of `/usr/lib`. But `CMAKE_INSTALL_FULL_SYSCONFDIR` is always `/etc`, not depending on `CMAKE_INSTALL_PREFIX`, but `CMAKE_INSTALL_FULL_LIBDIR` is set accordingly (at least on Arch). What am I doing wrong?

Edit: or maybe should I just use `CMAKE_INSTALL_PREFIX` because, eg. Mozilla docs tell me that Native Messaging manifest directory is __always__ `/usr/lib/mozilla/native-messaging-hosts`, but `CMAKE_INSTALL_LIBDIR` could be `lib64` on some distributions?
