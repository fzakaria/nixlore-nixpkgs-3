From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lgogdownloader fails to build
Date: Tue, 17 Dec 2019 21:55:02 +0000
Message-ID: <75836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75836
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
lgogdownloader fails to build on unstable. The configure phase breaks with error
```
CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
Please set them or make sure they are set and tested correctly in the CMake files:
/build/source/JSONCPP_INCLUDE_DIR
   used as include directory in directory /build/source

-- Configuring incomplete, errors occurred!
```
**To Reproduce**
Steps to reproduce the behavior:
1. Build lgogdownloader on master/unstable

**Additional context**
Caused by the following commit:
```
256a3735ec776680341ecfff0ce891d056532dec is the first bad commit
commit 256a3735ec776680341ecfff0ce891d056532dec
Author: R. RyanTM <ryantm-bot@ryantm.com>
Date:   Wed Nov 27 17:47:51 2019 -0800

    jsoncpp: 1.9.1 -> 1.9.2

 pkgs/development/libraries/jsoncpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.87, NixOS, 20.03pre204199.3140fa89c51 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(alex): `""`
 - channels(root): `"nixos-20.03pre205624.8636580d6f4, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75836
