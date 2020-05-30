From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Sat, 30 May 2020 15:26:35 +0000
Message-ID: <88012.rc432863719@nixpkgs.nixlore.dev>
In-Reply-To: <88012.patch.aeaa93c7e705@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev> <88012.patch.aeaa93c7e705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#discussion_r432863719
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webbrowser/default.nix b/pkgs/applications/networking/browsers/webbrowser/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  buildInputs = [
> +    alsaLib dbus dbus-glib ffmpeg fontconfig freetype yasm zip jack2 gtk2
> +    unzip gnome2.GConf
> +  ]
> +  ++ (with xorg; [
> +    libXt
> +  ]);

```suggestion
    unzip gnome2.GConf xorg.libXt
  ];
```
There's only the one dependency from `xorg` in the list, no reason to treat it in a special way
