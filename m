From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge2: init at 2.4.0
Date: Wed, 17 Aug 2016 14:18:38 +0000
Message-ID: <17796.c240426023@nixpkgs.nixlore.dev>
In-Reply-To: <17796@nixpkgs.nixlore.dev>
References: <17796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17796#issuecomment-240426023
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I do believe this issue is more related to Qt5 than KDE5.

Skrooge v2.4.0 relies still in Qt 5.5, because it requires QtWebKit. From the error message I think a new version of sqlite (3.13.0) has appeared and qt55 has not been rebuilt since then, right?

`sqlite` exists in `propagatedBuildInputs` of [qt55.qtbase](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/5.5/qtbase/default.nix) and Qt is indeed built against sqlite (from the same file the `-system-sqlite` flag can be seen).

Is there any reason qt55 is not built against the latest version of sqlite?

P.S. @FRidh Skrooge is indeed part of KDE Extragear, so I guess I could write a more KDE-oriented version (as in using `kdeWrapper`), let me know if I should do so.
