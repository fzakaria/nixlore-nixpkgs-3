From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of manually setting --enable/disable-static/shared flags
Date: Wed, 05 Dec 2018 02:16:50 +0000
Message-ID: <51540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51540
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We shouldn't be setting these flags in configureFlags. Packages built in nixpkgs should all have set:

- --disable-static
- --enable-shared

This is done automatically. Some places are setting this manually:

https://github.com/NixOS/nixpkgs/search?q=--enable-static
https://github.com/NixOS/nixpkgs/search?q=--disable-static
https://github.com/NixOS/nixpkgs/search?q=--enable-shared
https://github.com/NixOS/nixpkgs/search?q=--enable-shared

Most likely something else is going on that needs to be investigated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51540
