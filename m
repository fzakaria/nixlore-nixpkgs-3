From: "vonpost" <vonpost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtwebengine is not being built with proprietary codecs
Date: Sat, 10 Mar 2018 06:29:09 +0000
Message-ID: <36729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36729
X-GitHub-Login: vonpost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When building qtwebengine the proprietary codecs are disabled, even though in the `../qt-5/modules/qtengine.nix` file they are supposed to be enabled.

Possible cause is this: http://code.qt.io/cgit/qt/qtwebengine.git/tree/dist/changes-5.10.0/?h=v5.10.0#n29
In other words the WEBENGINE_CONFIG interface has been removed in Qt 5.10 and according to the documentation the new method is to use `./configure` with `-proprietary-codecs`.

### Steps to reproduce
Build qtwebengine from nixpkgs and then the configuration output will say

`Proprietary codecs ................................ no`

EDIT:

I can confirm that it was indeed the `WEBENGINE_CONFIG+=use_proprietary_codecs` that is the problem, it no longer exists.

I managed to solve this by letting changing the `qmakeFlag=["-- -proprietary-codec"];` in `qtwebengine.nix`, but before I had to change the position of the flags in the mkDerivation as well since none of the `CONFIG+=<option>` can come after the flag. As I am fairly new to NixOS as well as not quite understanding the structure of the Qt modules I won't be making a pull request, but if someone else wants to use my hack you can find it here https://github.com/vonpost/nixpkgs/commit/94c2c9b9c5d14fff7c73159a40998752039d3f4d which should suffice until someone who actually knows what they are doing can fix this.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03pre130932.cc4677c36ee"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36729
