From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Wed, 20 May 2020 14:51:14 +0000
Message-ID: <84117.c631523772@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-631523772
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build errors seem to have been introduced with [this  PR](https://github.com/yuzu-emu/yuzu/pull/3735) as suspected. FMT issue seems to match [this](https://github.com/NixOS/nixpkgs/issues/86622) (and possibly [this](https://github.com/NixOS/nixpkgs/issues/87473)? Not sure), as for the QTWebEngine one im not sure either. 

Edit: https://github.com/NixOS/nixpkgs/pull/63097/commits/d9b030c25d74f68f2c2e045149be47f0bfb4260d fixes the FMT issue. With that, and when we don't use the `-DYUZU_USE_QT_WEBENGINE=ON` CMake flag as to not encounter the webengine problem, it compiles the latest version fine. Note that we also have to add some more dependencies from nixpkgs as to not encounter conan, `catch2` and `nlohmann_json`.

We can just pernamently disable QtWebEngine, it's rarely useful. I only enabled it in the first place as to be closer to their CI.

I've also realized mainline does have releases, and we should probably use those instead of git revs. 249 is the last one i managed to get building, so I'll "update" to that.
