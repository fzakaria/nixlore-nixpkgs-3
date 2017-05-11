From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox plugin icedtea/jre stopped working
Date: Thu, 11 May 2017 16:40:58 +0000
Message-ID: <25710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25710
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have
```
{
  allowUnfree = true;
  firefox.jre = true;
  firefox.enableAdobeFlash = true;
...
```
```
$ nix-env -qaP --description firefox
nixos.firefox-esr    firefox-52.1.0esr  A web browser built from Firefox Extended Support Release source tree (with plugins: flashplayer-25.0.0.148, oraclejre-with-plugin-8u131)
nixpkgs.firefox-esr  firefox-52.1.1esr  A web browser built from Firefox Extended Support Release source tree (with plugins: flashplayer-25.0.0.171, oraclejre-with-plugin-8u131)
nixos.firefox        firefox-53.0       A web browser built from Firefox source tree (with plugins: flashplayer-25.0.0.148, oraclejre-with-plugin-8u131)
nixpkgs.firefox      firefox-53.0.2     A web browser built from Firefox source tree (with plugins: flashplayer-25.0.0.171, oraclejre-with-plugin-8u131)
```
I install firefox via `buildEnv`:
```
with import <nixpkgs> {};
buildEnv {
  name = "danbst-tools-env";
  ignoreCollisions = true;
  paths = [
    firefox
    ....
  ];
}
```
But JRE plugin isn't recognized by Firefox, about:plugins shows:
- OpenH264 Video Codec provided by Cisco Systems, Inc.
- Shockwave Flash

Same for icedtea - it isn't recognized.

This happend not a long time ago, I still have profile with working Icedtea plugin (firefox version Mozilla Firefox 52.0.2)

### Steps to reproduce
Install firefox with jre (or icedtea) and flash plugins. Then go to about:plugins

## Technical details

* System: 17.09.pre.7f3b857 (Hummingbird)
* Nix version: 1.11.9
* Nixpkgs version: "17.09pre106916.c5badb123a"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25710
