From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photivo: fix build with lensfun >= 0.3
Date: Sun, 05 Mar 2017 23:00:26 +0000
Message-ID: <23499.c284270776@nixpkgs.nixlore.dev>
In-Reply-To: <23499@nixpkgs.nixlore.dev>
References: <23499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23499#issuecomment-284270776
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the current commit is broken for me:

```
building path(s) ‘/nix/store/x0c2w5wzwn87vgfrzwxl9pz0v7riqhhc-photivo-2014-01-25’
unpacking sources
unpacking source archive /nix/store/my4wwhj7id1aqn0a95vqj7m70601qfl9-hg-archive
source root is hg-archive
patching sources
applying patch /nix/store/aswza9pn5mwxjj3w4jjygxa1ggyh3cvy-lensfun-0.3.patch
patching file Sources/ptConstants.h
Hunk #1 FAILED at 222 (different line endings).
1 out of 1 hunk FAILED -- saving rejects to file Sources/ptConstants.h.rej
patching file Sources/ptGuiOptions.cpp
Hunk #1 FAILED at 177 (different line endings).
1 out of 1 hunk FAILED -- saving rejects to file Sources/ptGuiOptions.cpp.rej
patching file Sources/ptMainWindow.cpp
Hunk #1 FAILED at 3067 (different line endings).
1 out of 1 hunk FAILED -- saving rejects to file Sources/ptMainWindow.cpp.rej
patching file Sources/ptProcessor.cpp
builder for ‘/nix/store/387vdx6yd47abkzr2d0x83w9di4cd0c2-photivo-2014-01-25.drv’ failed with exit code 1
error: build of ‘/nix/store/387vdx6yd47abkzr2d0x83w9di4cd0c2-photivo-2014-01-25.drv’ failedbuilding path(s) ‘/nix/store/x0c2w5wzwn87vgfrzwxl9pz0v7riqhhc-photivo-2014-01-25’
unpacking sources
unpacking source archive /nix/store/my4wwhj7id1aqn0a95vqj7m70601qfl9-hg-archive
source root is hg-archive
patching sources
applying patch /nix/store/aswza9pn5mwxjj3w4jjygxa1ggyh3cvy-lensfun-0.3.patch
patching file Sources/ptConstants.h
Hunk #1 FAILED at 222 (different line endings).
1 out of 1 hunk FAILED -- saving rejects to file Sources/ptConstants.h.rej
patching file Sources/ptGuiOptions.cpp
Hunk #1 FAILED at 177 (different line endings).
1 out of 1 hunk FAILED -- saving rejects to file Sources/ptGuiOptions.cpp.rej
patching file Sources/ptMainWindow.cpp
Hunk #1 FAILED at 3067 (different line endings).
1 out of 1 hunk FAILED -- saving rejects to file Sources/ptMainWindow.cpp.rej
patching file Sources/ptProcessor.cpp
builder for ‘/nix/store/387vdx6yd47abkzr2d0x83w9di4cd0c2-photivo-2014-01-25.drv’ failed with exit code 1
error: build of ‘/nix/store/387vdx6yd47abkzr2d0x83w9di4cd0c2-photivo-2014-01-25.drv’ failed
```
