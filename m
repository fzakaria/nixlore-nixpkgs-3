From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin.dde-kwin: init at 5.0.0
Date: Tue, 22 Oct 2019 13:43:18 +0000
Message-ID: <71614.c544968594@nixpkgs.nixlore.dev>
In-Reply-To: <71614@nixpkgs.nixlore.dev>
References: <71614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71614#issuecomment-544968594
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installed file `$out/lib/pkgconfig/dde-kwin.pc` contains the line below where the prefix is repeated:
```
libdir=/nix/store/zgfgfak1sp8ahc87r9qs9qmwgd65yiqf-dde-kwin-5.0.0//nix/store/zgfgfak1sp8ahc87r9qs9qmwgd65yiqf-dde-kwin-5.0.0/lib
```

**Edited**: It also has a hard coded path: 
```
Libs.private: -L/usr/X11R6/lib64 -lQt5X11Extras -lKF5WindowSystem -lQt5Widgets -lQt5Gui -lKF5ConfigCore -lKF5CoreAddons -lQt5Core -lGL -lpthread   
```
