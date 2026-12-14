From: "cbaconnier" <cbaconnier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] filen-desktop: 3.0.53 -> 3.0.55, fix runtime issues
Date: Mon, 14 Dec 2026 10:25:28 +0000
Message-ID: <599058.c7695432786@nixpkgs.nixlore.dev>
In-Reply-To: <599058@nixpkgs.nixlore.dev>
References: <599058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599058#issuecomment-7695432786
X-GitHub-Login: cbaconnier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214102528.jO3JpCeNziGTxGe-41Wfu7kxpLKRW76zM1qcaXwbDjg@z>

Thanks!
Tested on NixOS (x86_64-linux), works for me.

3.0.55 also fixes a sync worker crash I had with 3.0.53, which blocked my syncs.
```
ENOTDIR: not a directory, lstat '[redacted]/.filen.trash.local/<uuid>/<uuid>''
    at lstatSync (node:fs:1770:25)
    at #onFolderEvent (node:internal/fs/recursive_watch:268:21)
Worker exited with code 1.
```
Fixed upstream by https://github.com/FilenCloudDienste/filen-desktop/commit/86398f648510fff0f73d5361ead1dd70f7704591
