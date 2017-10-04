From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Regression_in_autofs:_cannot_open_mount_module_nfs_(/nix/st?= =?utf-8?q?ore/=E2=80=A6-autofs-5.1.3/lib/autofs/mount=5Fnfs.so:_undefined?= =?utf-8?q?_symbol:_xdr=5Fexports)?=
Date: Wed, 04 Oct 2017 15:39:10 +0000
Message-ID: <28282.c334197796@nixpkgs.nixlore.dev>
In-Reply-To: <28282@nixpkgs.nixlore.dev>
References: <28282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28282#issuecomment-334197796
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking through the build a bit more reveals something I don't understand at all: the makefile `strip`s `mount_xdr.o` and some other objects after compiling them, even though they have externs. Stripping a `.o` confuses me anyway as it makes it unlinkable. I'm confused now.   

As far as I can tell, getting rid of the strip commands does not break the build process anywhere, although I haven't tried patching the my installed copy to see if it fixes the bug.

If it does I will report back.
