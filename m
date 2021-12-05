From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Sun, 05 Dec 2021 03:59:24 +0000
Message-ID: <73404.c986162090@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-986162090
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm confused. I'm in `/tmp`, it's write-able, and I'm hitting this?

`/tmp` exists and is writable, but take a close look at this error line: `mktemp: failed to create directory via template ‘/mnt/tmp.kYftcsVwDN/initrd-secrets.XXXXXXXXXX’: No such file or directory`

It's attempting to create a file in a `/tmp.kYftcsVwDN` directory in the target root, which I am guessing does not exist, and `mktemp` then fails because it refuses to create parent directories. What is unclear to me is why `$TMPDIR` is apparently resolving to `/mnt/tmp.kYftcsVwDN`. How is this being set...?
