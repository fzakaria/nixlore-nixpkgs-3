From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] teamviewer: fixes for 15.09
Date: Mon, 21 Dec 2015 22:28:07 +0000
Message-ID: <11872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11872
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes some problems I had when trying to install teamviewer on 15.09 (with gracious help from `clever` and others on IRC). Two other problems (that I can remember off the top of my head) remain.

In `teamviewer/default.nix`:

```
    ${if stdenv.system == "x86_64-linux" then ''
      sed -i "s,TV_LD64_PATH=.*,TV_LD64_PATH=$(cat ${ld64})," script/tvw_config
    '' else ''
      sed -i ",TV_LD64_PATH=.*,d" script/tvw_config
    ''}
```

On my system, the first branch is taken. But at first the second branch was being taken due to `callPackage_i686` in `all-packages.nix` (which I fixed). This showed that the `sed` invocation in the second branch doesn't actually work: `sed` reports an error that `,` is not a command (and trying to put an `s` before it didn't help either). I don't know `sed` very well so I'm not sure what the right fix might be.

And once it finally installed and started up, the "Connect" button in the main window was missing, rendering the whole thing useless. I haven't the faintest clue what might be causing that. (I've since installed an Ubuntu VM to run teamviewer in, and there the Connect button shows up fine, so this is probably not (just) a bug in teamviewer-on-linux itself.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11872
base-commit: 8d6a8ad405730d91362152624d217e0caa377a00
