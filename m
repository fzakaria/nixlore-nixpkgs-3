From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Sat, 25 Jan 2020 18:53:57 +0000
Message-ID: <76420.c578432581@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-578432581
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you install your androidsdk for flutter? I got missing android sdk when running `flutter doctor`. I tried to install through `androidenv` and got error on accepting the license. I have posted it in #23910.

Hi, either you set `ANDROID_HOME` to the path of your Android SDK (downloaded from android studio or else), or, if you want to use with nix-shell / nix-build:
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  flutter = (import (builtins.fetchTarball
    "https://github.com/babariviere/nixpkgs/archive/flutter-init.tar.gz") {}).flutter;
in pkgs.mkShell {
  buildInputs = [ flutter ];

  ANDROID_HOME = "${pkgs.androidsdk_9_0}/libexec/android-sdk";
}
```
