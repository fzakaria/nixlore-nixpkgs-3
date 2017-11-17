From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.bitmap: init at 1.0.8
Date: Fri, 17 Nov 2017 17:49:48 +0000
Message-ID: <30837.c345314673@nixpkgs.nixlore.dev>
In-Reply-To: <30837@nixpkgs.nixlore.dev>
References: <30837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30837#issuecomment-345314673
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue:
```
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/etc/X11/en_US.UTF-8/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/etc/X11/en/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/etc/X11/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/etc/X11/en_US.UTF-8/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/etc/X11/en/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/etc/X11/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/share/X11/en_US.UTF-8/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/share/X11/en/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/share/X11/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/share/X11/en_US.UTF-8/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/share/X11/en/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/share/X11/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/lib/X11/en_US.UTF-8/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/lib/X11/en/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/lib/X11/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/lib/X11/en_US.UTF-8/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/lib/X11/en/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/4jx7q3dgpwy2j6k6rpiiblsyvcb7nb2x-libXt-1.1.5/lib/X11/app-defaults/Bitmap", R_OK) = -1 ENOENT (No such file or directory)
```

Bitmap is taking the `appdefaultdir` variable from libXt. Also it seems to ignore `--with-appdefaultdir=`
