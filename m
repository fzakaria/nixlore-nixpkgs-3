From: "jgertm" <jgertm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a react-native Android project fails (gradle)
Date: Tue, 05 Nov 2019 00:32:04 +0000
Message-ID: <72220.c549609997@nixpkgs.nixlore.dev>
In-Reply-To: <72220@nixpkgs.nixlore.dev>
References: <72220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72220#issuecomment-549609997
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PositronicBrain, I was able to work around this issue via this `shell.nix`:
```
{ pkgs ? import <nixpkgs> {config.android_sdk.accept_license = true;} }:

(pkgs.buildFHSUserEnv {
  name = "android-sdk-env";
  targetPkgs = pkgs: (with pkgs;
    [
      androidenv.androidPkgs_9_0.androidsdk
      glibc
    ]);
  runScript = "bash";
}).env
```
Make sure you kill your gradle daemon before entering!
