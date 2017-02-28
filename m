From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix build
Date: Tue, 28 Feb 2017 07:36:52 +0000
Message-ID: <23258.c282965066@nixpkgs.nixlore.dev>
In-Reply-To: <23258@nixpkgs.nixlore.dev>
References: <23258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23258#issuecomment-282965066
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ldd ./result/bin/VirtualBox  | grep -i qt
	libQt5Core.so.5 => /nix/store/rg4d03j01pa1vawgcvk7jcp4ba6aa61a-qtbase-5.7.1/lib/libQt5Core.so.5 (0x00007f008a928000)
	libQt5Gui.so.5 => /nix/store/rg4d03j01pa1vawgcvk7jcp4ba6aa61a-qtbase-5.7.1/lib/libQt5Gui.so.5 (0x00007f008a458000)
	libQt5Widgets.so.5 => /nix/store/rg4d03j01pa1vawgcvk7jcp4ba6aa61a-qtbase-5.7.1/lib/libQt5Widgets.so.5 (0x00007f0089db1000)
	libQt5PrintSupport.so.5 => /nix/store/rg4d03j01pa1vawgcvk7jcp4ba6aa61a-qtbase-5.7.1/lib/libQt5PrintSupport.so.5 (0x00007f008c6d9000)
	libQt5OpenGL.so.5 => /nix/store/rg4d03j01pa1vawgcvk7jcp4ba6aa61a-qtbase-5.7.1/lib/libQt5OpenGL.so.5 (0x00007f008c67a000)
	libQt5X11Extras.so.5 => /nix/store/33nzidin0xiazj2h6mm6aws50hyfqbry-qtx11extras-5.7.1/lib/libQt5X11Extras.so.5 (0x00007f008c674000)
```

Only qt5.7 references. Where does it pick up 5.6?
