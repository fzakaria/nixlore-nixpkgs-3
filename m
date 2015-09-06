From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ibus-anthy: fixup path in share/ibus/component/anthy.xml
Date: Sun, 06 Sep 2015 19:10:22 +0000
Message-ID: <9685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9685
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently due to [this commit](https://github.com/ibus/ibus-anthy/commit/51ff84e0ffce0eb72dd093a890dd4f4cfdbc6c61) we now have a variable instead of a store path in `$out/share/ibus/component/anthy.xml`:
``` xml
        <exec>${exec_prefix}/libexec/ibus-engine-anthy --ibus</exec>
```
Fixes #9676.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9685
base-commit: ffc12580a68be65951a1847bb188c80d46962924
