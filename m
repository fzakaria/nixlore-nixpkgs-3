From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt55.fcitx-qt5 don't build qt5 plugin folder
Date: Tue, 26 Jul 2016 15:48:46 +0000
Message-ID: <17252.c235311670@nixpkgs.nixlore.dev>
In-Reply-To: <17252@nixpkgs.nixlore.dev>
References: <17252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17252#issuecomment-235311670
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure yet, but I suspect this could be due to `extra-cmake-modules` using a different `qmake` than `fcitx-qt5`. The Qt setup hooks changed recently in a way that might expose this. We should be building the KDE Frameworks with all the available Qt versions anyway (since they are just libraries) so I am going to try that first.
