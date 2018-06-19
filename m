From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: Fail build on wrong gn args
Date: Tue, 19 Jun 2018 00:12:03 +0000
Message-ID: <42189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42189
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building chromium with `gn` args like this

https://github.com/NixOS/nixpkgs/blob/4f9f2cbb40d37f975fd71693941973b36c1569ca/pkgs/applications/networking/browsers/chromium/common.nix#L218-L219

and the gn args aren't known/accepted by chromium (like the above one actually is that is still given incorrectly in 18.03), it will print:
```
WARNING at build arg file (use "gn args <out_dir>" to edit):22:13: Build argument has no effect.
use_gconf = false
            ^----
```
but continue to build anyway, which can be super surprising when your build doesn't do what you expect.

We should catch that when building.

Unfortunately `gn` doesn't seem to have a feature to warn.

But we can run `gn check DIR buildtarget` to see the `WARNING` in stdout and grep for it:
```
gn check out/Release/ chrome
WARNING at build arg file (use "gn args <out_dir>" to edit):22:13: Build argument has no effect.
use_gconf = false
```
I have confirmed that `gn check` only seems to work that way when giving a build target, like `chrome`.

CC @bendlas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42189
