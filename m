From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Sat, 07 Dec 2019 08:48:57 +0000
Message-ID: <75138.rc355109580@nixpkgs.nixlore.dev>
In-Reply-To: <75138.rc355109182@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.rc355109182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r355109580
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    sha256 = "08c8j7wv56zf8mfgjfhd0wc1bbrw0dj1lmlawvsxwfajnnyjsm0d";
> +  };
> +
> +  NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/gio-unix-2.0" ]; # TODO: https://github.com/NixOS/nixpkgs/issues/36468
> +
> +  patches = [
> +    ./py-override.patch # details see https://github.com/linuxmint/xapps/pull/65
> +  ];

I also noticed this expression produces a messed up directory tree
```
└── usr
    ├── bin
    │   ├── pastebin
    │   ├── upload-system-info
    │   └── xfce4-set-wallpaper
    └── share
        └── icons
            └── hicolor
                └── scalable
                    ├── actions
                    │   ├── add-files-to-archive-symbolic.svg
                    │   ├── category-search-symbolic.svg
                    │   ├── extract-archive-symbolic.svg
                    │   ├── media-mount-symbolic.svg
                    │   ├── view-bottom-pane-symbolic.svg
                    │   ├── view-left-pane-symbolic-rtl.svg
                    │   ├── view-left-pane-symbolic.svg
                    │   ├── view-right-pane-symbolic-rtl.svg
                    │   ├── view-right-pane-symbolic.svg
                    │   ├── view-top-pane-symbolic.svg
                    │   ├── xapp-go-history-next-symbolic-rtl.svg
                    │   ├── xapp-go-history-next-symbolic.svg
                    │   ├── xapp-go-history-previous-symbolic-rtl.svg
                    │   ├── xapp-go-history-previous-symbolic.svg
                    │   ├── xapp-search-entire-word-symbolic.svg
                    │   ├── xapp-search-wrap-symbolic.svg
                    │   ├── xapp-text-case-symbolic.svg
                    │   └── xapp-use-regex-symbolic.svg
                    └── categories
                        ├── xapp-prefs-behavior-symbolic.svg
                        ├── xapp-prefs-display-symbolic.svg
                        ├── xapp-prefs-plugins-symbolic.svg
                        ├── xapp-prefs-preview-symbolic.svg
                        └── xapp-prefs-toolbar-symbolic.svg
```
I believe my patch fixes that.
