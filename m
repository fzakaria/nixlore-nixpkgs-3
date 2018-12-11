From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lvm2: 2.02.177 -> 2.03.01
Date: Tue, 11 Dec 2018 01:12:02 +0000
Message-ID: <51756.c446035295@nixpkgs.nixlore.dev>
In-Reply-To: <51756@nixpkgs.nixlore.dev>
References: <51756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51756#issuecomment-446035295
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, seems like `2.03.00` removed  applib, the flag is no longer [recognized](https://hydra.nixos.org/build/85820869/nixlog/1):
> configure: WARNING: unrecognized options: --disable-static, --enable-applib

The lvm2 [commit](https://sourceware.org/git/?p=lvm2.git;a=commit;h=b67ef90438052d3e01f563cdd25e2268f4e02c20) removing it.

[osquery](https://hydra.nixos.org/build/85820869) breaks due to the removal:
> .../block_devices.cpp:24:10: fatal error: lvm2app.h: No such file or directory

`osquery` master [still depends on this](https://github.com/facebook/osquery/blob/master/osquery/tables/system/linux/block_devices.cpp#L24), so it's not enough to upgrade `osquery`.

cc latest `osquery` maintainer @Ma27
