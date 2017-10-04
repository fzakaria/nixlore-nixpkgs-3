From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Regression_in_autofs:_cannot_open_mount_module_nfs_(/nix/st?= =?utf-8?q?ore/=E2=80=A6-autofs-5.1.3/lib/autofs/mount=5Fnfs.so:_undefined?= =?utf-8?q?_symbol:_xdr=5Fexports)?=
Date: Wed, 04 Oct 2017 15:08:36 +0000
Message-ID: <28282.c334187406@nixpkgs.nixlore.dev>
In-Reply-To: <28282@nixpkgs.nixlore.dev>
References: <28282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28282#issuecomment-334187406
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further interesting facts are that
```
$ nm -D /nix/store/0z24sp79mdd58g5wk9pn6954g1zbzjy8-autofs-5.1.3/lib/autofs/mount_nfs.so
```
reports a symbol called `xdr_exports` is mentioned there but not defined there, so I guess `mount_nfs.so` expects to be linked into something which has that symbol?
