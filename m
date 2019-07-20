From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapid-photo-downloader: 0.9.14 -> 0.9.15
Date: Sat, 20 Jul 2019 20:04:24 +0000
Message-ID: <65175.c513495283@nixpkgs.nixlore.dev>
In-Reply-To: <65175@nixpkgs.nixlore.dev>
References: <65175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65175#issuecomment-513495283
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine, but errors when ran.
```
$ ./rapid-photo-downloader 
Traceback (most recent call last):
  File "/nix/store/m5ilb57sj614w2y5xil0yi914xa737f6-rapid-photo-downloader-0.9.15/bin/.rapid-photo-downloader-wrapped", line 7, in <module>
    from raphodo.rapid import main
  File "/nix/store/m5ilb57sj614w2y5xil0yi914xa737f6-rapid-photo-downloader-0.9.15/lib/python3.7/site-packages/raphodo/rapid.py", line 125, in <module>
    from raphodo.thumbnaildisplay import (
  File "/nix/store/m5ilb57sj614w2y5xil0yi914xa737f6-rapid-photo-downloader-0.9.15/lib/python3.7/site-packages/raphodo/thumbnaildisplay.py", line 70, in <module>
    from raphodo.rpdsql import ThumbnailRowsSQL, ThumbnailRow
  File "/nix/store/m5ilb57sj614w2y5xil0yi914xa737f6-rapid-photo-downloader-0.9.15/lib/python3.7/site-packages/raphodo/rpdsql.py", line 32, in <module>
    from tenacity import retry, stop_after_attempt
ModuleNotFoundError: No module named 'tenacity'
```
