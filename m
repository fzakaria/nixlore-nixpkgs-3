From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting `environment.noXlibs = true` causes openjdk to rebuild
Date: Mon, 12 Jun 2017 00:40:51 +0000
Message-ID: <26523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26523
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Setting `environment.noXlibs = true` causes openjdk to rebuild from source.
In particular, it changes `dbus` package, which is a dep for some graphical stuff in JDK.

As a solution, I'd like `openjdk_minimal` and build it on hydra.
Another solution, is not to use `environment.noXlibs = true` on JDK-enabled servers... Not a big deal, in fact. Just wanted to document this.

### Steps to reproduce
Set the above-mentioned option and configure `services.tomcat.enable = true;`

## Technical details

* System: nixos-17.03
* Nixpkgs version: 05126bc8503a37bfd2fe80867eb5b0bea287c633

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26523
