From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom is broken in master
Date: Fri, 25 May 2018 11:18:41 +0000
Message-ID: <40776.c392022194@nixpkgs.nixlore.dev>
In-Reply-To: <40776@nixpkgs.nixlore.dev>
References: <40776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40776#issuecomment-392022194
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can "emulate" install zoom_latest with the following
```
$ nix-env -i $(nix-build -E 'with import <nixpkgs> {}; zoom-us.overrideAttrs (sup: { src = (import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/master.tar.gz") {}).zoom-us.src;})')
```
In most cases it will work.

@srhb maybe you know what is the source of impurity? It looks like V4L tries to communicate to system libc. But why should it, if it has own libc in closure?
