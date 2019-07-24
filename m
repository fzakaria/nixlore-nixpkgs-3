From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmc-mpris: init at 2019-04-12
Date: Wed, 24 Jul 2019 17:08:26 +0000
Message-ID: <64891.rc306922760@nixpkgs.nixlore.dev>
In-Reply-To: <64891.rc306179385@nixpkgs.nixlore.dev>
References: <64891@nixpkgs.nixlore.dev> <64891.rc306179385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64891#discussion_r306922760
X-GitHub-Login: doronbehar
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

@f1u77y it's very kind of you to respond here :) If I understand you correctly, you are suggesting to use `DESTDIR` instead of `PREFIX` right? As a fairly beginner NixOS user, I can testify that to my understanding this is the essence of NixOS' functional programming - it is better explained [here](https://nixos.org/nixos/nix-pills/working-derivation.html#idm140737316223792).

If wmc-mpris would have used standard [GNU install dirs](https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html), as @worldofpeace has suggested in [his previous comment](https://github.com/NixOS/nixpkgs/pull/64891#discussion_r306501728), setting `-DCMAKE_INSTALL_PREFIX` in our build according to our casual preferences would have been enough and no further work was to be done on your side.

[The PR I've added in your repo](https://github.com/f1u77y/wmc-mpris/pull/5) is a mere starting point towards a complete compatibility with GNU's standard install directories. Thanks for merging it :)

@worldofpeace I have to get going now so I will update the revision here shortly.
