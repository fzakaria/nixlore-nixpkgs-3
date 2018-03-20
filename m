From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Tue, 20 Mar 2018 14:25:12 +0000
Message-ID: <36893.c374616657@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-374616657
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, finally got gnome-shell up and running :smile: 

![screenshot from 2018-03-20 15-04-48](https://user-images.githubusercontent.com/71978/37659503-1550e524-2c48-11e8-95b4-aa4fab4d9c10.png)

Two commits which should be good I think:

- `adwaita-icon-theme` needed to know about `shared-mime-info` at build time through `XDG_DATA_DIRS` (might be better ways to solve this, but should be okay): b4a85a3a86740d03bf7d2e7fd61f4cc51590c8e7

- `gnome-shell` needed to know about `networkmanagerapplet` at runtime (as it would otherwise crash): 52fc545e88f98fab3a68623395f658a40925907e

And one really ugly hack to get `webkitgtk`  building: 02afdde3308abf44abb93773223dc4cbe9877c36. Need a better solution there.
