From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications fail due to xcb plugin mismatch
Date: Sun, 10 Sep 2017 15:25:03 +0000
Message-ID: <24256.c328349797@nixpkgs.nixlore.dev>
In-Reply-To: <24256@nixpkgs.nixlore.dev>
References: <24256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24256#issuecomment-328349797
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was running it as ./result/bin/tribler (so not installed at all).

Unfortunately, that is not expected to work. I don't know how to make programs work from the store while also integrating correctly into desktop environments like KDE or LXDE. (This is a really terrible trade-off and I will entertain any suggestion to fix it.) A work-around is to set `QT_QPA_PLATFORM_PLUGIN_PATH` in `shellHook` so that at least `nix-shell` will work.
