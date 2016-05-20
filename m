From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-qt5 is not working with qt55 applications
Date: Fri, 20 May 2016 15:12:22 +0000
Message-ID: <15569.c220633185@nixpkgs.nixlore.dev>
In-Reply-To: <15569@nixpkgs.nixlore.dev>
References: <15569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15569#issuecomment-220633185
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't realize fcitx-qt5 depended on KDE 5 as well as Qt 5. In that case, there is no way to have multiple versions of fcitx-qt5.

This is unfortunate.

It seems that `fcitx-qt5` is only using ecm in a [few places](https://github.com/fcitx/fcitx-qt5/search?q=ECM&type=Code&utf8=%E2%9C%93), I wonder if it could be patched to remove the dependency so it could go in `qt5LibsFun`.

I will search in this direction and update the issue when I make some progress.
