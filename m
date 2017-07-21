From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 1.3.3 -> 2016.12
Date: Fri, 21 Jul 2017 12:05:30 +0000
Message-ID: <26680.c316983965@nixpkgs.nixlore.dev>
In-Reply-To: <26680@nixpkgs.nixlore.dev>
References: <26680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26680#issuecomment-316983965
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so the problem is:

```
[/tmp/nix-build-meshlab-2016.12.drv-0]$ ldd ./meshlab-v2016.12-src/src/distrib/plugins/libfilter_ssynth.so | grep tmp
	libQt5OpenGL.so.5 => /tmp/nix-build-meshlab-2016.12.drv-0/__nix_qt5__/lib/libQt5OpenGL.so.5 (0x00007f6b1d3b2000)
	libQt5Widgets.so.5 => /tmp/nix-build-meshlab-2016.12.drv-0/__nix_qt5__/lib/libQt5Widgets.so.5 (0x00007f6b1cd55000)
	libQt5Gui.so.5 => /tmp/nix-build-meshlab-2016.12.drv-0/__nix_qt5__/lib/libQt5Gui.so.5 (0x00007f6b1c8a1000)
	libQt5Xml.so.5 => /tmp/nix-build-meshlab-2016.12.drv-0/__nix_qt5__/lib/libQt5Xml.so.5 (0x00007f6b1c865000)
	libQt5XmlPatterns.so.5 => /tmp/nix-build-meshlab-2016.12.drv-0/__nix_qt5__/lib/libQt5XmlPatterns.so.5 (0x00007f6b1c479000)
	libQt5Network.so.5 => /tmp/nix-build-meshlab-2016.12.drv-0/__nix_qt5__/lib/libQt5Network.so.5 (0x00007f6b1c2e2000)
	libQt5Script.so.5 => /tmp/nix-build-meshlab-2016.12.drv-0/__nix_qt5__/lib/libQt5Script.so.5 (0x00007f6b1c04d000)
	libQt5Core.so.5 => /tmp/nix-build-meshlab-2016.12.drv-0/__nix_qt5__/lib/libQt5Core.so.5 (0x00007f6b1bbaf000)
```

I don't know why this is. I don't even know why that directory is there or where it should be instead. "I just want to build a QT app" :D

But this looks similar to #27174.

So maybe @ttuegel knows how to do this correctly?
