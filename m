From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xterm 327 italic text crash
Date: Sun, 29 Jan 2017 16:05:47 +0000
Message-ID: <22271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22271
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/issues/17170 was reported by me some time ago.

The point there was that xterm crashed for me if _italic_ text was shown. For example when editing markdown files in vim. 497156a6ba broke that again.

### Steps to reproduce

Build xterm _after_ 497156a6ba (latest unstable), fire up `vim /tmp/test.md` and type `some _text_`. xterm crashes instantly when "t" is typed, which should be italic. Other ways to produce this crash are possible, of course...

Now `git revert 497156a6ba`, build xterm again and retry: Issue gone.

## Technical details

* System: 17.03pre99626.f1ba2c8 (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "17.03pre99626.f1ba2c8"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22271
