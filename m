From: "shokinn" <shokinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KeePass won't start - wrong quotation marks in .keepass-wrapped
Date: Mon, 27 Mar 2017 13:59:01 +0000
Message-ID: <24387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24387
X-GitHub-Login: shokinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
KeePass won't open because there is a missing quotation mark after `mono` and one to much after `KeePass.exe` 
```
#! /nix/store/fibk8jc2iwswn1q1d7aw98pcw2l3lzjf-bash-4.4-p12/bin/bash -e
exec "/nix/store/9m51rc30dkxymllz5mcahs40f8b3pw4k-mono-4.0.4.1/bin/mono "/nix/store/9q9r5ymw0al217w9ms9g1xyls9z7iyfv-keepass-2.35/lib/dotnet/keepass/KeePass.exe""  "${extraFlagsArray[@]}" "$@"
```


### Steps to reproduce
* Use unstable Channel.
* Install KeePass
* just try to start KeePass via `keepass`


## Technical details

* System: 17.09pre104410.65593e6 (Hummingbird)
* Nix version: 1.11.8
* Nixpkgs version: 17.09pre104410.65593e6
* pkg-name: keepass-2.35

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24387
