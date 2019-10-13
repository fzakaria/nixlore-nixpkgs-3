From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm: hardcode path to plymouth
Date: Sun, 13 Oct 2019 00:52:36 +0000
Message-ID: <71064.rc334258231@nixpkgs.nixlore.dev>
In-Reply-To: <71064.rc334258122@nixpkgs.nixlore.dev>
References: <71064@nixpkgs.nixlore.dev> <71064.rc334258122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71064#discussion_r334258231
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm/default.nix b/pkgs/applications/display-managers/lightdm/default.nix
> @@ -78,6 +110,10 @@ stdenv.mkDerivation rec {
>        --replace /bin/rm ${busybox}/bin/rm
>    '';
>  
> +  postInstall = ''
> +    rm -rf $out/share/apparmor.d $out/share/init

my mistake, it's at `etc`

```
result
├── bin
│   ├── dm-tool
│   └── lightdm
├── etc
│   ├── apparmor.d
│   │   ├── abstractions
│   │   │   ├── lightdm
│   │   │   └── lightdm_chromium-browser
│   │   └── lightdm-guest-session
│   ├── dbus-1
│   │   └── system.d
│   │       └── org.freedesktop.DisplayManager.conf
│   ├── init
│   │   └── lightdm.conf
│   ├── lightdm
│   │   ├── keys.conf
│   │   ├── lightdm.conf
│   │   └── users.conf
│   └── pam.d
│       ├── lightdm
│       ├── lightdm-autologin
│       └── lightdm-greeter
```
