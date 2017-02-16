From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QOwnNotes: init at 17.03.08
Date: Thu, 16 Feb 2017 09:51:49 +0000
Message-ID: <22836.c280284582@nixpkgs.nixlore.dev>
In-Reply-To: <22836@nixpkgs.nixlore.dev>
References: <22836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22836#issuecomment-280284582
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The loading of the library `libqminimal.so` is the reason that Qt 5.6.1 loaded from Qt 5.6.2.
This snippet with wrapQtProgram is not enough to avoid that library from `/nix/store/7...g-system-path/lib/qt5/plugins/platforms/libqminimal.so`.
```
  preFixup = ''
    wrapQtProgram $out/bin/QOwnNotes \
      --set QT_PLUGIN_PATH "$out/plugins"
  '';
```
