From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv substitute: fail on non-existant input file
Date: Fri, 26 Aug 2016 16:33:26 +0000
Message-ID: <18019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18019
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Citing @edolstra in #9744:

> For example, the upower expression has:
> 
> ```
>   substituteInPlace src/notify-upower.sh \
>     --replace /usr/bin/dbus-send ${dbus_tools}/bin/dbus-send
> ```
> 
> but src/notify-upower.sh doesn't exist. The builder just prints
> 
> cat: src/notify-upower.sh: No such file or directory
> 
> and continues.

fixes #9744

This makes this a hard error, we've had this enabled for a few weeks on our master branch and fixed some errors, and pushed them to nixos/nixpkgs master already, but there probably are more cases, these are very simple to fix by simply removing the invocation and checking if another file needs substituting in its place. Could warrant its own jobset on hydra, but I'd be inclined to push it to staging directly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18019
base-commit: c8a7e0b54054e2f1fa33252ff1920f6b192593e1
