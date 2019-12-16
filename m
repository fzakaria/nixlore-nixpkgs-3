From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pango broken on darwin
Date: Mon, 16 Dec 2019 06:36:24 +0000
Message-ID: <75748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75748
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Pango now requires harfbuzz to build built with coretext, which is fine because we have harfbuzzFull. However, pango's include path for it is just `#include <hb-coretext.h>` when it should be `#include <harfbuzz/hb-coretext.h>`

I'm not sure how to tell meson to use a different include path :/

**To Reproduce**
on darwin: `nix-build -A pango`

**Expected behavior**
builds

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75748
