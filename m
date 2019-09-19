From: "gyroninja" <gyroninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emoji Fonts Crash st
Date: Thu, 19 Sep 2019 03:27:45 +0000
Message-ID: <69073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69073
X-GitHub-Login: gyroninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Due to #67667  being merged st now tries to load `/nix/store/hash-noto-fonts-emoji-2018-08-10-unicode11/share/fonts/noto/NotoColorEmoji.ttf` and then "crashes" with
```X Error of failed request:  BadLength (poly request too large or internal Xlib length error)
  Major opcode of failed request:  139 (RENDER)
  Minor opcode of failed request:  20 (RenderAddGlyphs)
  Serial number of failed request:  15
  Current serial number in output stream:  29
```

A related upstream issue is https://gitlab.freedesktop.org/xorg/lib/libxft/issues/6

Preferably this can be fixed by removing emojis from default fonts.

**To Reproduce**
Paste  🤣 into st and it will happen.

**Expected behavior**
St should remain open and possibly just print a missing symbol symbol.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.71, NixOS, 19.09pre192418.e19054ab3cd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09pre192418.e19054ab3cd"`
 - channels(redacted): `"home-manager, redacted"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69073
