From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcachegrind: init at 16.12.3
Date: Sun, 19 Mar 2017 05:58:00 +0000
Message-ID: <23812.c287596570@nixpkgs.nixlore.dev>
In-Reply-To: <23812@nixpkgs.nixlore.dev>
References: <23812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23812#issuecomment-287596570
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest to apply these changes: https://github.com/orivej/nixpkgs/commit/qcachegrind

1. Now that qt5 is qt58 which is not yet available for darwin, you can't use `pkgs.qmakeHook`. You can use `libsForQt57.callPackage` to bring in `qmakeHook`  compatible with Qt 5.7.
2. The version might as well be updated to 16.12.3.
3. Delete unused inputs: makeWrapper and graphviz. Yes, running qcachegrind may invoke graphviz, but simply mentioning graphviz in buildInputs will not help installed qcachegrind find it.
4. Do not lose permissions with `cp -r` , use `cp -a` or `cp -p`.
5. There seems to be no reason to install cgview as an app bundle — it is a terminal application that can not be launched from the menu.
