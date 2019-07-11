From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam + Bumblebee?
Date: Thu, 11 Jul 2019 13:37:47 +0000
Message-ID: <63940.c510488812@nixpkgs.nixlore.dev>
In-Reply-To: <63940@nixpkgs.nixlore.dev>
References: <63940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63940#issuecomment-510488812
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Thanks! Maybe someone else could help.
```
$ nix run nixpkgs.steam-run-native nixpkgs.glxinfo -c steam-run bash
```
```
$ optirun glxgears
```
works
```
$ __GLVND_DISALLOW_PATCHING=1 primusrun glxgears
```
only works when __GLVND_DISALLOW_PATCHING=1 is set, otherwise `X Error of failed request: BadMatch (invalid parameter attributes)` error is shown (which is not error seen in Steam, more details #48795)

The error in description is only shown under Steam
