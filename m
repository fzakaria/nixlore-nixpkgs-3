From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-network-utils: init at 0.1.2
Date: Sat, 06 Apr 2019 09:52:03 +0000
Message-ID: <59038.c480490968@nixpkgs.nixlore.dev>
In-Reply-To: <59038@nixpkgs.nixlore.dev>
References: <59038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59038#issuecomment-480490968
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The installed configuration file for pkg-config:
> 
> ```
> prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
> [...]
> ```
> I am not sure whether the first line can stay as it is.

Other packages have a `*.pc` file with `qtbase` in the prefix as well:

```
$ find /nix/store/*/lib/pkgconfig -name "*.pc" | xargs grep --color "prefix.*=.*qtbase"
/nix/store/dqgc6xxg9hdxbcbq67xl9xkk6wjzipbw-dtkwidget-2.0.10/lib/pkgconfig/dtkwidget.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/f86qfg964p23c1fhwav02ygyj8n1n5k1-dde-qt-dbus-factory-1.1.1/lib/pkgconfig/dframeworkdbus.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/hzqm6v98y7qinlyn44c7p5kzhblbh9fd-system-path/lib/pkgconfig/dtkwidget.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/hzqm6v98y7qinlyn44c7p5kzhblbh9fd-system-path/lib/pkgconfig/dframeworkdbus.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/hzqm6v98y7qinlyn44c7p5kzhblbh9fd-system-path/lib/pkgconfig/dtkwm.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/hzqm6v98y7qinlyn44c7p5kzhblbh9fd-system-path/lib/pkgconfig/gsettings-qt.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/hzqm6v98y7qinlyn44c7p5kzhblbh9fd-system-path/lib/pkgconfig/dde-network-utils.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/hzqm6v98y7qinlyn44c7p5kzhblbh9fd-system-path/lib/pkgconfig/dtkcore.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/i5hkb29wwdiqq0a96pb4h3zgl0fcbn2n-dde-network-utils-0.1.2/lib/pkgconfig/dde-network-utils.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/r0wpcgv0gh9aklfx46rawsjdx8g0kz24-dtkcore-2.0.10/lib/pkgconfig/dtkcore.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/sj25s075byn18r5m3m5dz7y8lxnpgd2c-qtbase-5.12.0-dev/lib/pkgconfig/Qt5OpenGL.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/sj25s075byn18r5m3m5dz7y8lxnpgd2c-qtbase-5.12.0-dev/lib/pkgconfig/Qt5Xml.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/sj25s075byn18r5m3m5dz7y8lxnpgd2c-qtbase-5.12.0-dev/lib/pkgconfig/Qt5Network.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/sj25s075byn18r5m3m5dz7y8lxnpgd2c-qtbase-5.12.0-dev/lib/pkgconfig/Qt5Concurrent.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/sj25s075byn18r5m3m5dz7y8lxnpgd2c-qtbase-5.12.0-dev/lib/pkgconfig/Qt5Sql.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/sj25s075byn18r5m3m5dz7y8lxnpgd2c-qtbase-5.12.0-dev/lib/pkgconfig/Qt5OpenGLExtensions.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/sj25s075byn18r5m3m5dz7y8lxnpgd2c-qtbase-5.12.0-dev/lib/pkgconfig/Qt5PrintSupport.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/sj25s075byn18r5m3m5dz7y8lxnpgd2c-qtbase-5.12.0-dev/lib/pkgconfig/Qt5Widgets.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/sj25s075byn18r5m3m5dz7y8lxnpgd2c-qtbase-5.12.0-dev/lib/pkgconfig/Qt5Core.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/sj25s075byn18r5m3m5dz7y8lxnpgd2c-qtbase-5.12.0-dev/lib/pkgconfig/Qt5Gui.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/sj25s075byn18r5m3m5dz7y8lxnpgd2c-qtbase-5.12.0-dev/lib/pkgconfig/Qt5Test.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/sj25s075byn18r5m3m5dz7y8lxnpgd2c-qtbase-5.12.0-dev/lib/pkgconfig/Qt5DBus.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/sqd45f6x83ksc7c7r71krbc1g9w3p61f-gsettings-qt-0.1.20170824/lib/pkgconfig/gsettings-qt.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
/nix/store/x27ikvrgm5gddpmpgl5nil0rbsrzipyz-dtkwm-2.0.9/lib/pkgconfig/dtkwm.pc:prefix=/nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
```

Is this ok?

**Edit**: adding `QMAKE_PKGCONFIG_PREFIX = $$PREFIX'` to `dde-network-utils.pro` would fix this.
But I am not sure it is needed.

Is it better to have this fix in the patch file, or with sed in `postPatch`?

**Edit**: fxed it using the patch file.
