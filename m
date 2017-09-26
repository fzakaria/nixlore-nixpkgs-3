From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm does not follow the xserver keymap attributes
Date: Tue, 26 Sep 2017 14:21:59 +0000
Message-ID: <14318.c332214410@nixpkgs.nixlore.dev>
In-Reply-To: <14318@nixpkgs.nixlore.dev>
References: <14318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14318#issuecomment-332214410
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would this work?
> 
> ```
> {services.xserver.desktopManager.gnome3.extraGSettingsOverrides = ''
>   [org.gnome.desktop.input-sources]
>   sources=[('xkb', 'cz+qwerty')]
>   xkb-options=['compose:caps']
> '';}
> ```

Doesn't work for me.

Putting the code from https://github.com/NixOS/nixpkgs/issues/14318#issuecomment-309250231 into a `.nix` file, importing that from `/etc/nixos/configuration.nix` and setting `services.xserver.localectlFix.enable = true` there does work for me though.
