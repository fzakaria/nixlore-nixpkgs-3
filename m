From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emscripten package should have a setup hook to set EMSCRIPTEN_ROOT_PATH and EMSCRIPTEN
Date: Sun, 03 Sep 2017 12:21:11 +0000
Message-ID: <28929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28929
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emscripten makes use of these 2 variables when integrating with cmake, it's easy to set it up now:

```
EMSCRIPTEN_ROOT_PATH='${emscripten}/share/emscripten'
EMSCRIPTEN='${emscripten}/share/emscripten'
```

https://github.com/kripken/emscripten/search?utf8=%E2%9C%93&q=EMSCRIPTEN_ROOT_PATH&type=

I would create a PR, but I'm not fully sure how to write setup hooks atm.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28929
