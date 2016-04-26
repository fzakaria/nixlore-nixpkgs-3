From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 does not find shared_mime_info installed as user
Date: Tue, 26 Apr 2016 14:43:36 +0000
Message-ID: <15006.c214768421@nixpkgs.nixlore.dev>
In-Reply-To: <15006@nixpkgs.nixlore.dev>
References: <15006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15006#issuecomment-214768421
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is regression from NixOS 15.09.

The problem is not just with KDE. It's with fundamental tools like `xdg-mime`.
An easy way to test is with `xdg-mime`. It should work like this:

``` bash
$ xdg-mime query filetype .
inode/directory
```

From using `strace` on `xdg-mime` i learned a few things.
XDG_DATA_DIRS is used to find mime information under `$dir/share/mime`. If `$dir/share/mime/mime.cache` is found that is used. Otherwise `$dir/share/mime/types` is read.
When shared_mime_info is installed system-wide, a basic set of mime information is available under `/run/current-system/sw/share/mime/`.
