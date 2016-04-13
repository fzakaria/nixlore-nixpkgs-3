From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt 5's new build hook breaks popular qmake pattern
Date: Wed, 13 Apr 2016 22:59:46 +0000
Message-ID: <14670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14670
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With new Qt 5 hook user must run `preConfigure` to ensure that specially-crafted `qmake` gets in path or use `$QMAKE` -- otherwise it won't work. This breaks a rather popular pattern of doing `configurePhase = "qmake PREFIX=$out";`. I think this is a good use case and we shouldn't break it.

From what I see in the hook it sets several things in `envHook` and then adds `qmake` to `PATH` only in `preConfigureHook`. Why can't we add it earlier? Maybe do it in some other hook? I would have proposed a patch myself but I can't understand at which point `envHooks` are called -- there is no mention of them in `setup.sh`.

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14670
