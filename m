From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use F2FS instead of ext4 in SD card images
Date: Fri, 29 Jun 2018 03:16:13 +0000
Message-ID: <42242.c401235233@nixpkgs.nixlore.dev>
In-Reply-To: <42242@nixpkgs.nixlore.dev>
References: <42242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42242#issuecomment-401235233
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`f2fs-tools` has `sload.f2fs`, which does pretty much the same thing:

    sload.f2fs - load directories and files into the device directly

I'll PR a bump to 1.10 which supports a `-T` argument for setting a fixed timestamp similar to `make-ext4-fs.nix`.
