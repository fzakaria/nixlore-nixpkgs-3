From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Mon, 25 May 2020 22:20:54 +0000
Message-ID: <88767.rc430087014@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429636138@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429636138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r430087014
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = "libgnome-volume-control";
> +    rev = "ae1a34aafce7026b8c0f65a43c9192d756fe1057";
> +    sha256 = "0a4qh5pgyjki904qf7qmvqz2ksxb0p8xhgl2aixfbhixn0pw6saw";
> +  };
> +
> +  # The upstream desktop file in phosh repo points to a stub executable

After patching `$out/usr/local/share/applications/sm.puri.Squeekboard.desktop` to point to the absolute path of squeekboard,, it seems that Phosh doesn't find the keyboard. I don't know if the cause is that squeekboard.desktop doesn't have:

```
 X-GNOME-Autostart-Phase=Panel
 X-GNOME-Provides=inputmethod
 X-GNOME-Autostart-Notify=true
 X-GNOME-AutoRestart=true
```
