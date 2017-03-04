From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx: fix fcitx-qt5 attribute path
Date: Sat, 04 Mar 2017 00:13:14 +0000
Message-ID: <23411.c284105886@nixpkgs.nixlore.dev>
In-Reply-To: <23411@nixpkgs.nixlore.dev>
References: <23411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23411#issuecomment-284105886
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Thanks for looking into this!

> Does fcitx-qt5 provide any shared objects besides a plugin?

As far as I know it is only a plugin.
But, I remember there was an incompatibility with Qt 5.5 applications as pointed in https://github.com/NixOS/nixpkgs/issues/15569#issuecomment-220589183 that motivated the move of `fcitx-qt5` in `qt5LibsFun`.

> If not, it should be moved out of libsForQt5 into the top level because it only needs to be built with the latest Qt version.

I have not followed the recent changes of the Qt structure in nixpkgs, but will that ensure that #15569 like incompatibilities will not happen anymore?
