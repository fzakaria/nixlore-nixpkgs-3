From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Fri, 01 Oct 2021 19:16:40 +0000
Message-ID: <73404.c932489080@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-932489080
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps re-use this:
https://github.com/NixOS/nixpkgs/blob/4df44299d65029ccc7b08d8b5d2008f63362e074/nixos/modules/system/boot/stage-1.nix#L378
```
tmp=$(mktemp -d ''${TMPDIR:-/tmp}/initrd-secrets.XXXXXXXXXX)
```
Or rather we need some more info about what the exact failure is. Does /tmp exist? How is it mounted? TMPDIR? etc.

This error (`mktemp: failed to create directory via template ‘/mnt/tmp.DiGCku8IJk/initrd-secrets.XXXXXXXXXX’: No such file or directory`) suggests the tmp is built in the mount space during nixos-install.
