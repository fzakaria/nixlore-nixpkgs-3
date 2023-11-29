From: "asininemonkey" <asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BD+ decoding library does not work
Date: Wed, 29 Nov 2023 22:56:00 +0000
Message-ID: <75646.c1832829819@nixpkgs.nixlore.dev>
In-Reply-To: <75646@nixpkgs.nixlore.dev>
References: <75646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75646#issuecomment-1832829819
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue using the latest 23.11 beta and the following configuration:

```
{ config, pkgs, ... }:

let
  libbluray = pkgs.libbluray.override {
    withAACS = true;
    withBDplus = true;
    withJava = true;
  };

  vlc = pkgs.vlc.override { inherit libbluray; };
in

{ environment.systemPackages = [ vlc ] }
```

I get the following similar errors:

```
bdj.c:795: BD-J check: Failed to load JVM library
bdj.c:795: BD-J check: Failed to load JVM library
[00007face4001190] libbluray demux: First play: 1, Top menu: 0
HDMV Titles: 0, BD-J Titles: 4, Other: 4
[00007face4001190] libbluray demux error: BD-J menus not supported. Playing without menus. BD-J support: 1, JVM found: 0, JVM usable: 0
```
