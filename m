From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS Catalina 10.15 Beta
Date: Sat, 29 Jun 2019 11:17:11 +0000
Message-ID: <63918.c506949506@nixpkgs.nixlore.dev>
In-Reply-To: <63918@nixpkgs.nixlore.dev>
References: <63918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63918#issuecomment-506949506
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, the relevant keywords seem to be “Volume Group” (see `man diskutil`) and “Firmlink”.
(This issue is turning into a non-Nix-specific macOS digging thing...)

```
› diskutil ap listGroups
APFS Container (1 found)
|
+-- Container disk1 1CB0B9F2-E0E6-47B1-8A0D-69F58A82A8D4
    |
    +-> Volume Group E1343DAE-B8CD-300B-B768-DAB4D057FD9D
        =================================================
        APFS Volume Disk (Role):   disk1s1 (Data)
        Name:                      Macintosh HD - Data
        Volume UUID:               E1343DAE-B8CD-300B-B768-DAB4D057FD9D
        Capacity Consumed:         221868994560 B (221.9 GB)
        -------------------------------------------------
        APFS Volume Disk (Role):   disk1s5 (System)
        Name:                      Macintosh HD
        Volume UUID:               AA6B623F-23C7-4CFF-A5EC-F275B26FB6E4
        Capacity Consumed:         10322522112 B (10.3 GB)
```
