From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide a way to customize the xdg-user-dirs
Date: Sat, 24 Aug 2019 13:36:29 +0000
Message-ID: <33282.c524550842@nixpkgs.nixlore.dev>
In-Reply-To: <33282@nixpkgs.nixlore.dev>
References: <33282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33282#issuecomment-524550842
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, there are several issues here:

1. As https://github.com/NixOS/nixpkgs/issues/33282#issuecomment-357383680 correctly points out, `XDG_CONFIG_DIRS` is profile-relative variable and since it is set, `/etc/xdg` will not be used as per the [spec](https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html#variables):

> If `$XDG_CONFIG_DIRS` is either not set or empty, a value equal to /etc/xdg should be used. 

2. We could add `(pkgs.writeTextFile { name = "user-dirs.defaults"; text = "…"; destination = "/etc/xdg/user-dirs.defaults"; })` to `environment.systemPackages` which would add it to `XDG_CONFIG_DIRS` but that will conflict with the file from the preset file from the `xdg-user-dirs` package [installed by `gnome3` module](https://github.com/NixOS/nixpkgs/blob/83d179fc090f2d3c0bb7b26b614dceb05cb8b84a/nixos/modules/services/x11/desktop-managers/gnome3.nix#L236).

3. Okay, I have came up with the following abomination to add to your `configuration.nix`:

```nix
  imports = [
    ({lib, pkgs, ...}: {
      environment.systemPackages = lib.mkBefore [
        (pkgs.writeTextFile {
          name = "user-dirs.defaults";
          text = ''
            XDG_DESKTOP_DIR=system/desktop
            XDG_DOWNLOAD_DIR=downloads
            XDG_TEMPLATES_DIR=system/templates
            XDG_PUBLICSHARE_DIR=system/public
            XDG_DOCUMENTS_DIR=documents
            XDG_MUSIC_DIR=media/music
            XDG_PICTURES_DIR=media/photos
            XDG_VIDEOS_DIR=media/video
          '';
          destination = "/etc/xdg/user-dirs.defaults";
        })
      ];
    })
  ];
```

But again, it does not work. Turns out we are prefixing the `XDG_CONFIG_DIRS` with presets when running [`xdg-user-dirs-update`](https://github.com/NixOS/nixpkgs/blob/ffbad0f656da7cce92c92bde1e2c059df8df7fe8/pkgs/tools/X11/xdg-user-dirs/default.nix#L15). So we need to [patch](https://github.com/NixOS/nixpkgs/pull/67389) as well.

With the patch and the horrendous snippet, I can confirm the expected directories were created.

We should try to find out how to make the environment variable contain `/etc/xdg` before all the profile-related stuff so that the simple solution works.
