From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Thu, 06 Apr 2017 01:15:56 +0000
Message-ID: <24563.c292041651@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-292041651
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I've bisected so far:

```$ git bisect log
git bisect start
# good: [40cb02e11c186cdb61989a6c425fc6bc2dfa9b5c] Merge remote-tracking branch 'jerith666/ha-current10' into current8
git bisect good 40cb02e11c186cdb61989a6c425fc6bc2dfa9b5c
# bad: [96e7f5597b98de49a52b54f21d38cdf756e58fff] Merge remote-tracking branch 'jerith666/ha-current10' into current8
git bisect bad 96e7f5597b98de49a52b54f21d38cdf756e58fff
# skip: [a8e259777271e0fe7e7d8b47dccfe4c266dc4860] Merge pull request #23161 from AndersonTorres/freecell-solver
git bisect skip a8e259777271e0fe7e7d8b47dccfe4c266dc4860
# skip: [9a976c09ba9b810a8ef0cd0ce9a6e60b26eaad87] Merge pull request #23963 from dtzWill/feature/irkerd
git bisect skip 9a976c09ba9b810a8ef0cd0ce9a6e60b26eaad87
# bad: [77b5d22df3af5a231f6abafcb35839eebe8dc315] gmtp: init at 1.3.10 (#24178)
git bisect bad 77b5d22df3af5a231f6abafcb35839eebe8dc315
# good: [6505c6e3df519bbf800f302e9ba14923b9dabee5] keepass-keeagent: init at 0.8.1
git bisect good 6505c6e3df519bbf800f302e9ba14923b9dabee5
# skip: [3b762fb201629bcb72cdc74481f93c275ab71e45] Merge pull request #24049 from ndowens/rapcad
git bisect skip 3b762fb201629bcb72cdc74481f93c275ab71e45
# skip: [bcbaa8b8dd2c6c7019da608407b392e36046169f] Merge pull request #24040 from barrucadu/vsftpd-no_anon_password
git bisect skip bcbaa8b8dd2c6c7019da608407b392e36046169f
# bad: [88341c4d2b289eefdaa94c6390975a14f15b4fb7] Revert "doc: remove double space"
git bisect bad 88341c4d2b289eefdaa94c6390975a14f15b4fb7
# skip: [cc9bdcc2173dc5491c1b33f4ae497dec3609b6e8] Merge pull request #23802 from ndowens/libp11
git bisect skip cc9bdcc2173dc5491c1b33f4ae497dec3609b6e8
# bad: [20e62c3b76732d664c591b5927acc8a79e7cfc91] Merge pull request #24030 from ndowens/fontmatrix
git bisect bad 20e62c3b76732d664c591b5927acc8a79e7cfc91
# skip: [309f10b00c358779fc754d11fbcf72ff08593f36] Merge pull request #23134 from ljli/earlyoom-init
git bisect skip 309f10b00c358779fc754d11fbcf72ff08593f36
# skip: [953616907493c5b81ba3ec9dd86f1422f4d1fcd3] nixos/treewide: remove boolean examples for options
git bisect skip 953616907493c5b81ba3ec9dd86f1422f4d1fcd3
# skip: [559abb2604fe85ee558fea45f507d735d950fd7d] perlPackages.TestRunPluginAlternateInterpreters: init at 0.0124
git bisect skip 559abb2604fe85ee558fea45f507d735d950fd7d
# skip: [7dccfd49aa6f78b3c550564a0614605c5b35fcb3] iosevka: 1.4.2 -> 1.11.4
git bisect skip 7dccfd49aa6f78b3c550564a0614605c5b35fcb3
# skip: [a53f1c0f74ee868aa7e7d317a72410e99af1fe04] perlPackages.TaskTestRunAllPlugins: init at 0.0105
git bisect skip a53f1c0f74ee868aa7e7d317a72410e99af1fe04
```
