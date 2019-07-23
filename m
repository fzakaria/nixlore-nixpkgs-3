From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmc-mpris: init at 2019-04-12
Date: Tue, 23 Jul 2019 19:30:08 +0000
Message-ID: <64891.rc306494098@nixpkgs.nixlore.dev>
In-Reply-To: <64891.rc306179385@nixpkgs.nixlore.dev>
References: <64891@nixpkgs.nixlore.dev> <64891.rc306179385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64891#discussion_r306494098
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

From some reason I get this tree:

```
/nix/store/8m617gad3fz0vwm1n833807dhwb03fs3-wmc-mpris-unstable
├── bin
│   └── web-media-controller
├── etc
│   ├── chromium
│   │   └── native-messaging-hosts
│   │       └── me.f1u77y.web_media_controller.json
│   └── var
│       └── empty
│           └── chrome
│               └── native-messaging-hosts
│                   └── me.f1u77y.web_media_controller.json
└── lib
    └── mozilla
        └── native-messaging-hosts
            └── me.f1u77y.web_media_controller.json

11 directories, 4 files
```

That `$out/etc/var/empty/chrome` doesn't feel right.. I've used the following `postPatch`:

```
    substituteInPlace CMakeLists.txt \
      --replace /etc/ $out/etc/ \
      --replace /usr/lib/ $out/lib/

```
