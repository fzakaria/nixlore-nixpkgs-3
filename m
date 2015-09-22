From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-bin-developer-edition-launcher: init at 1.0.0
Date: Tue, 22 Sep 2015 03:27:17 +0000
Message-ID: <9995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9995
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package add a downloader and launcher for Firefox Developer Edition, formerly known as Firefox Aurora, which is the next version of Firefox Beta.

Example:

current Firefox Release: Firefox 40
Firefox Beta: Firefox 41
Firefox Developer Edition: Firefox 42
https://wiki.mozilla.org/Release_Management/Release_Process
## What is this?

This package installs a small bash script:
1. downloads and installs the latest Firefox Developer Edition into the specified directory (the default is ~/.firefox_aurora),
2. patchelf it, and
3. launches it with appropriate environment variables.
## Why?

From Firefox 44, add-on developers must use Developer Edition or Nightly to develop add-ons.
https://wiki.mozilla.org/Addons/Extension_Signing
## Why not install the binary into /nix/store?

Firefox Developer Edition is released every morning. The Mozilla overrides the archive file daily, so that we cannot fix a hash.
https://wiki.mozilla.org/Release_Management/Release_Process

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9995
base-commit: fbaaa9cccc868bd9cb33b97c08997ca37e9a66b8
