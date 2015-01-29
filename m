From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libtoxcore, utox, qtox, toxic: Update to the newest Dev version
Date: Thu, 29 Jan 2015 23:55:31 +0000
Message-ID: <6065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6065
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**New**
libtoxcore, utox, qtox, toxic: Update to the newest Dev version

I compiled everything that is using libtoxcore (`[root@nixos:~/nixpkgs]# grep -ril libtoxcore .`) and everything seems to be working fine => utox, qtox, toxic, tox-prpl .

**Old**
_utox and libtoxcore: Update to the newest Alpha version 0.2.k_

_libtoxcore updated as well as a dependency for "utox", otherwise build failed with `error: 'Tox_Options' has no member named 'proxy_type'`_

_\- utox & pidgin's toxprpl plugin compiled well_

_\- haven't tested: qtox, toxic, tox-bootstrapd_

_@devs: is there any way I could inherit and override the existing libtoxcore inside the `pkgs/applications/networking/instant-messengers/utox/default.nix` itself?  (override values like version and sha256)
The reason I would want to do so is to avoid possibility of breaking other apps which depend on previous version of the libtoxcore, thus keeping `pkgs/development/libraries/libtoxcore/default.nix` unchanged._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6065
base-commit: 2d19af84de6eb711bb421ac9224b0aa737a45ef0
