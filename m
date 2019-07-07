From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] deepin.startdde: init at 5.0.1
Date: Sun, 07 Jul 2019 01:45:47 +0000
Message-ID: <63813.rc300846991@nixpkgs.nixlore.dev>
In-Reply-To: <63813.patch.ee7041cdf6fa@nixpkgs.nixlore.dev>
References: <63813@nixpkgs.nixlore.dev> <63813.patch.ee7041cdf6fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63813#discussion_r300846991
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/startdde/default.nix b/pkgs/desktops/deepin/startdde/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +     fixPath ${deepin-turbo}         /usr/lib/deepin-turbo/booster-dtkwidget   misc/auto_launch/chinese.json
> +     fixPath ${dde-daemon}           /usr/lib/deepin-daemon/dde-session-daemon misc/auto_launch/chinese.json misc/auto_launch/default.json
> +     fixPath ${dde-dock}             /usr/bin/dde-dock                         misc/auto_launch/chinese.json misc/auto_launch/default.json
> +     fixPath ${dde-file-manager}     /usr/bin/dde-desktop                      misc/auto_launch/chinese.json misc/auto_launch/default.json
> +     fixPath $out                    /usr/bin/startdde                         misc/deepin-session
> +    #fixPath ?                       /usr/lib/lightdm/config-error-dialog.sh   misc/deepin-session  # provided by lightdm on deepin linux
> +    #fixPath ?                       /usr/sbin/lightdm-session                 misc/deepin-session  # provided by lightdm on deepin linux
> +     fixPath $out                    /usr/sbin/deepin-session                  misc/lightdm.conf

NixOS default moves everything in `sbin` to `bin` and makes `sbin` a symlink to `bin`.
So it would be best for all references to `sbin` to be to `bin`.
