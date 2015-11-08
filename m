From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt 5.5 qtmultimedia has missing plugins (gstreamer)
Date: Sun, 08 Nov 2015 09:26:35 +0000
Message-ID: <10879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10879
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the mediaservice plugins in Qt 5.5:

```
$ nix-build -A qt55.qtmultimedia -Q && ls -1 result/lib/qt5/plugins/mediaservice/
/nix/store/ji28da47s9ib8ysg7ns7f88awglqz6vh-qtmultimedia-5.5.0
libqtmedia_audioengine.so
```

It lacks a few libraries compared to Qt 5.4:

```
$ nix-build -A qt54.multimedia -Q && ls -1 result/lib/qt5/plugins/mediaservice/
/nix/store/0anpmz654yfsaz5ygjv8x4xp3ghkd2rs-qtmultimedia-5.4.2
libgstaudiodecoder.so
libgstcamerabin.so
libgstmediacapture.so
libgstmediaplayer.so
```

I thought adding pkgconfig to qtmultimedia buildInputs would fix it, similarly to 449b6028a64fae427fdce4abf126825bd8aaf260 ("qt5.multimedia: fix gstreamer support"). But that didn't add more libraries to the mediaservice/ directory.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10879
