From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mytetra: init at 1.42.2
Date: Fri, 17 Mar 2017 20:05:54 +0000
Message-ID: <23922.c287457839@nixpkgs.nixlore.dev>
In-Reply-To: <23922@nixpkgs.nixlore.dev>
References: <23922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23922#issuecomment-287457839
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't get tray icon to show. The program uses the following code
`src/views/mainWindow/MainWindow.cpp`
```c++
  QIcon icon = QIcon(":/resource/pic/logo.svg");
  trayIcon->setIcon(icon);
  setWindowIcon(icon);
```
When I put PNG icon, it works, but not the SVG. @ttuegel please help! :) wrapQtProgram doesn't make any change. Maybe it's just because I'm on 17.03-beta channel, and the package is built with the stuff from master, dunno.

---

@ttuegel Thank you! It's linking:
```
$ ldd bin/mytetra | grep -i svg
        libQt5Svg.so.5 => /nix/store/mr1l6i5wnvi1jlnm5f439jxyx51lcmfn-qt-5.7.1/lib/libQt5Svg.so.5 (0x00007f7700c39000)
```
libpng too, since some UI elements are png images
```
libpng16.so.16 => /nix/store/lbq1pdql98h7xh25j4rx8k7gyrvy77fa-libpng-apng-1.6.28/lib/libpng16.so.16 (0x00007f1a60d60000)
```
Also this program uses a lot of svg icons in the UI, they are rendered correctly. But tray icon is not visible - again svg is used for that, if I swap it with other format like png - then tray icon becomes visible
