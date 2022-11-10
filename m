From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Thu, 10 Nov 2022 14:08:56 +0000
Message-ID: <73404.c1310333440@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-1310333440
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> confirm if it solves this issue as well

There are probably several distinct issues being reported here.
I don't know if your patch fixed the `mktemp: failed to create directory...` error but it doesn't solve the `cp: cannot stat /mnt/path/needed/for/initrd/secrets/` one.
I still have to bind mount `/mnt/path/needed/for/initrd/secrets` inside `/mnt/mnt` for the installation to succeeds.
