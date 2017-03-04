From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx: fix fcitx-qt5 attribute path
Date: Sat, 04 Mar 2017 16:02:46 +0000
Message-ID: <23411.c284160569@nixpkgs.nixlore.dev>
In-Reply-To: <23411@nixpkgs.nixlore.dev>
References: <23411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23411#issuecomment-284160569
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But, I remember there was an incompatibility with Qt 5.5 applications as pointed in #15569 (comment) that motivated the move of fcitx-qt5 in qt5LibsFun.

Qt plugins are backward ABI-compatible, i.e. a plugin built with Qt 5.8 will work with any version of Qt 5 <= 5.8. The only reason this would fail is if the plugin uses private Qt headers, and I recall that is the case here. Putting it in `libsForQt5` doesn't really solve the problem because a user can only have one version installed at a time: either their Qt 5.5 applications work, or their Qt 5.6 applications, but never both at the same time. The only real solution here is to file a bug upstream: the package is broken by design. Until there is a better resolution, though, I think you're right to keep it in `libsForQt5`.
