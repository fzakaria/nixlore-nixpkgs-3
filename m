From: "angordeyev" <angordeyev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Sun, 05 Jan 2020 19:18:45 +0000
Message-ID: <73077.c570939227@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-570939227
X-GitHub-Login: angordeyev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Late thanks to everybody.

Works fine in Chromium, does not work when Chrome is the default browser.

Steps to reproduce:
1. Set Chrome as the default browser
2. run in a terminal:
```
export LD_PRELOAD='/nix/store/5zmj09p2vnpn6rhkysfci5gjmawwr96n-libredirect-0/lib/libredirect.so' 
```
3. ```xdg-open https://nixos.org``` does not work

google-chrome-stable itself cannot be loaded after LD_PRELOAD is set, is it google-chrome-stable package bug?

I have looked into the google-chrome package, there is nothing uncommon except LD_LIBRARY_PATH. May it cause the problem?
