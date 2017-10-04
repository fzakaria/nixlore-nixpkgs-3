From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Regression_in_autofs:_cannot_open_mount_module_nfs_(/nix/st?= =?utf-8?q?ore/=E2=80=A6-autofs-5.1.3/lib/autofs/mount=5Fnfs.so:_undefined?= =?utf-8?q?_symbol:_xdr=5Fexports)?=
Date: Wed, 04 Oct 2017 15:22:56 +0000
Message-ID: <28282.c334192252@nixpkgs.nixlore.dev>
In-Reply-To: <28282@nixpkgs.nixlore.dev>
References: <28282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28282#issuecomment-334192252
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going into the build I find that the `xdr_exports` symbol ought to be defined in `lib/mount_xdr.o`, but that appears to contain no symbols at all. I don't have any idea why this would happen, as `mount_xdr.c` looks pretty boilerplate and does contain the definition for `xdr_exports` and a bunch of other stuff.

`objdump -x -s mount_xdr.o` says that there are no symbols and very little else in the object.
