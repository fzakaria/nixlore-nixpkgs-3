From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fwupd: 1.0.5 update & cleanups
Date: Sun, 01 Apr 2018 16:04:47 +0000
Message-ID: <35065.c377796918@nixpkgs.nixlore.dev>
In-Reply-To: <35065@nixpkgs.nixlore.dev>
References: <35065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35065#issuecomment-377796918
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the changes in https://github.com/Moredread/nixpkgs/commit/67250f386d73e4a71b30271a6e1b09f7566442d1 it fails now with

```
> fwupdmgr update 
Downloading 0.1.2.1 for XPS 13 9370 System Firmware...
Updating 0.1.2.1 on XPS 13 9370 System Firmware...
Decompressing…         [***************************************]
Authenticating…        [***************************************]
Scheduling…            [***************************************]
UEFI firmware update failed: {error #0} libfwup.c:1513 get_fd_and_media_path(): mkostemps(/boot/EFI/nixos/fw/fwupdate-2BaElw.cap) failed: Read-only file system
```

although that path should be writable.
