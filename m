From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to build own build of package
Date: Mon, 27 Apr 2020 22:09:24 +0000
Message-ID: <86149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86149
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that is more a mix of a packaging request and a question:

I want to use the youtubeviewer package:
[link to the file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/perl-modules/WWW-YoutubeViewer/default.nix)

but it lacks the optional dependency of Unicode linebreak:
> [WARN] Please install Unicode::GCString or Text::CharWidth in order to use this functionality.

So I thought let's load a modified version of this package similar than a modified emacs package I could add in a nix package so I tried that:

```
{ pkgs ? import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz) {} }:
let
  my-youtubeviewer = (
    pkgs.perl530Packages.WWWYoutubeViewer.override {
      propagatedBuildInputs = [
        LWP
        LWPProtocolHttps
        DataDump
        JSON
        UnicodeLineBreak
      ];
    });
in my-youtubeviewer
```

Can somebody explain me what I am missing or if that is not possible or to difficult add this functionality to the package? I can install that unicodelinebreak package manually but youtubeviewer then don't finds it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86149
