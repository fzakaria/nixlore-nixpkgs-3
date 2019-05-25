From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tridactyl-native: init at 1.14.9
Date: Sat, 25 May 2019 18:16:19 +0000
Message-ID: <61703.c495938181@nixpkgs.nixlore.dev>
In-Reply-To: <61703@nixpkgs.nixlore.dev>
References: <61703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61703#issuecomment-495938181
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I can't get it to work myself. I rebuilt my firefox with this patch, and I know it has a reference to the json file, but after installing the extension, the `:native` command tells me it's not installed.

```
$ cat $(which firefox)
#! /nix/store/yjkch3aia9ny4dq42dbcjrdwqb1y8c33-bash-4.4-p23/bin/bash -e
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+':'}'/nix/store/czh92g266as0d468m5v9zrsbw3z5gz6k-systemd-239.20190219-lib/lib:/nix/store/pmv45xnczps301qqaa5rj79kawv5cmgn-ffmpeg-3.4.6/lib:/nix/store/2i9yxzjlllac73r0v3p82ysc8iah823i-libkrb5-1.17/lib:/nix/store/dg0gs6ld2v8a28mgkabs7zd1kmby25y7-libpulseaudio-12.2/lib:/nix/store/czh92g266as0d468m5v9zrsbw3z5gz6k-systemd-239.20190219-lib/lib64:/nix/store/pmv45xnczps301qqaa5rj79kawv5cmgn-ffmpeg-3.4.6/lib64:/nix/store/2i9yxzjlllac73r0v3p82ysc8iah823i-libkrb5-1.17/lib64:/nix/store/dg0gs6ld2v8a28mgkabs7zd1kmby25y7-libpulseaudio-12.2/lib64'
export GTK_PATH=$GTK_PATH${GTK_PATH:+:}'/nix/store/a08dw9n16fd1zmb40gn3gxmlbaxa5p24-libcanberra-0.30/lib/gtk-2.0/'
export PATH=$PATH${PATH:+':'}'/nix/store/9r49sclrw78m8v133kyrqq0dvlflz8v1-firefox-66.0.3/bin'
export MOZ_APP_LAUNCHER='firefox'
export MOZ_SYSTEM_DIR='/nix/store/9r49sclrw78m8v133kyrqq0dvlflz8v1-firefox-66.0.3/lib/mozilla'
export XDG_DATA_DIRS='/nix/store/sawhigii98n4zj5jmipk07nb0w7g9nhi-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0:/nix/store/3vysp8jf0jx1vf8wvsz84zqviqj8gp4s-gtk+3-3.24.8/share/gsettings-schemas/gtk+3-3.24.8:/nix/store/sawhigii98n4zj5jmipk07nb0w7g9nhi-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0:/nix/store/3vysp8jf0jx1vf8wvsz84zqviqj8gp4s-gtk+3-3.24.8/share/gsettings-schemas/gtk+3-3.24.8'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS=$XDG_DATA_DIRS${XDG_DATA_DIRS:+':'}'/nix/store/n0m4p38g16xkgd6jx5j8901si5py6blk-adwaita-icon-theme-3.32.0/share'
exec "/nix/store/r9v2m05990vr3v58g4lgafix1p3sknyh-firefox-unwrapped-66.0.3/bin/firefox"  "${extraFlagsArray[@]}" "$@"

$ ls /nix/store/9r49sclrw78m8v133kyrqq0dvlflz8v1-firefox-66.0.3/lib/mozilla/native-messaging-hosts
com.dannyvankooten.browserpass.json
com.github.browserpass.native.json
tridactyl.json
```

Do you know what the problem could be?

(I did restart firefox)
