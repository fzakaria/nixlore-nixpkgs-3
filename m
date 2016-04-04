From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Mon, 04 Apr 2016 15:10:02 +0000
Message-ID: <14417.c205341697@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-205341697
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Download https://gist.github.com/taku0/f988cd6c0f1151f8ee89bc7aa24bdcfb to a temporary directory.
2. `git fetch --force upstream pull/14417/head:pull_14417` in nixpkgs directory.
3. `git checkout pull_14417 -b tmp`
4. `git rebase master` (optional)
5. `nixos-rebuild build-vm -I nixpkgs=~/src/nixpkgs -I nixos-config=./configuration.nix` where `~/src/nixpkgs` and `./configuration.nix` should be adjusted.
6. `./result/bin/run-nixos-vm`
7. Login as `alice` with password `alice`.
8. (Ignore KDE error message)
9. Open `konsole` from start menu.
10. `uim-pref-gtk`
11. Open “SKK 辞書” (SKK dictionaries) group.
12. Focus “個人辞書ファイル” (Personal dictionary file) text field.
13. Ensure Anthy is enabled (leftmost button on the uim toolbar)
14. Switch Anthy input mode (2nd button from the left on the uim toolbar) to “ひらがな” mode.
15. Type some words into the text field, e.g. `ka`.
16. Error messages is dumped to the konsole.

![screenshot](https://cloud.githubusercontent.com/assets/870673/14252494/93a57afc-fac2-11e5-84d3-3e8a49c2108a.png)
