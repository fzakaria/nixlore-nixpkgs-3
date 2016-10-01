From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Sat, 01 Oct 2016 12:18:01 +0000
Message-ID: <18209.c250909459@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-250909459
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @ttuegel 4cf7839305df45d83b97fd14b27169b7d6a56ff7 breaks kde5 test, I just confirmed that.

Interesting part from the log:

```
machine# [  323.815824] xsession[875]: QMetaProperty::read: Unable to handle unregistered datatype 'KWayland::Server::SurfaceInterface*' for property 'KWin::Toplevel::surface'
machine# [  323.822767] xsession[875]: CreateNotify: 31457283
machine# [  323.885256] org.kde.kded5[918]: KCrash: Application 'kded5' crashing...
machine# [  323.887724] org.kde.kded5[918]: KCrash: Attempting to start /run/current-system/sw/lib/libexec/drkonqi from kdeinit
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
machine: exit status 0
machine: no match 'kscreenlocker_greet' on '^Desktop '
machine: no match 'ksmserver' on '^Desktop '
machine: no match 'krunner' on '^Desktop '
machine: no match 'KWin' on '^Desktop '
machine# [  325.056211] xsession[875]: CreateNotify: 33554435
machine# [  326.043951] drkonqi[1897]: segfault at 0 ip           (null) sp 00007ffcbbecdb58 error 14 in drkonqi[400000+a3000]
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
machine: exit status 0
machine: no match 'kscreenlocker_greet' on '^Desktop '
machine: no match 'ksmserver' on '^Desktop '
machine: no match 'krunner' on '^Desktop '
machine: no match 'KWin' on '^Desktop '
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
machine: exit status 0
machine: no match 'kscreenlocker_greet' on '^Desktop '
machine: no match 'ksmserver' on '^Desktop '
machine: no match 'krunner' on '^Desktop '
machine: no match 'KWin' on '^Desktop '
machine# [  326.877214] xsession[875]: file:///nix/store/ims7bz253ajj693mz83y1yh8s4zvxbnq-plasma-workspace-5.7.4/share/plasma/look-and-feel/org.kde.breeze.desktop/contents/components/InfoPane.qml:54:22: Unable to assign [undefined] to int
machine# [  326.924325] xsession[875]: file:///nix/store/ims7bz253ajj693mz83y1yh8s4zvxbnq-plasma-workspace-5.7.4/share/plasma/look-and-feel/org.kde.breeze.desktop/contents/components/UserDelegate.qml:82:9: QML Image: Cannot open: file:///nix/store/ims7bz253ajj693mz83y1yh8s4zvxbnq-plasma-workspace-5.7.4/share/plasma/look-and-feel/org.kde.breeze.desktop/contents/components/user-identity
```
