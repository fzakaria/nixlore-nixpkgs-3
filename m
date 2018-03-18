From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium update on NixOS 17.09 breaks Ctrl-C (copy)
Date: Sun, 18 Mar 2018 12:23:50 +0000
Message-ID: <37314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37314
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Since commit 27c57b03325e644d548975a210f9ffa2463984a6 (chromium: 64.0.3282.186 -> 65.0.3325.146) and ae0b65aacc6ae35c8920aac0bde8445a60f4e623 (Merge pull request #36690 from YorikSar/fix-chromium-build), I can no longer copy text (Ctrl-C or right-click and select "copy") in Chromium. Pressing Ctrl-C results in this error from Chromium:

```
  Aw, snap!
  Something went wrong while displaying this webpage.
```

### Steps to reproduce
0. Rebuild system on recent NixOS 17.09 channel.
1. Open a webpage in Chromium.
2. Select some text.
3. Press Ctrl-C (or right-click and select "copy").
4. See the following error message:
  Aw, snap!
  Something went wrong while displaying this webpage.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.git.ae0b65a (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3149.ae0b65aacc6"`
 - channels(bfo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37314
