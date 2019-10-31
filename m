From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itstool: 2.0.2 -> 2.0.6
Date: Thu, 31 Oct 2019 08:53:22 +0000
Message-ID: <72342.c548271290@nixpkgs.nixlore.dev>
In-Reply-To: <72342@nixpkgs.nixlore.dev>
References: <72342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72342#issuecomment-548271290
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



The zenity build failure is not related to itstool.  Zenity builds just fine when the itstool 2.0.6 bump is applied immediately after the 2.0.4 -> 2.0.2 revert.  I think this command will find the commit that introduced the zenity build failure:
```
git bisect start 6b7f343121b3d77a1c17532c900f8aa40ad8c5e2 4b649a99d8461c980e7028a693387dc48033c1f7
git bisect run bash -c 'git log -n1 -p 0c999c7521ee52dd00566643f3600627783d2550 | patch -p1 && nix-build -A gnome3.zenity -I nixpkgs=.; status=$?; git checkout pkgs/development/tools/misc/itstool/default.nix; exit $status'
```
