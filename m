From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [aarch64] The sd-image-aarch64 FAT32 partition does not pass `fsck`
Date: Wed, 28 Nov 2018 01:21:47 +0000
Message-ID: <51150.c442281959@nixpkgs.nixlore.dev>
In-Reply-To: <51150@nixpkgs.nixlore.dev>
References: <51150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51150#issuecomment-442281959
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating `mtools` to 4.0.21 fixes part of the issue:

```
[...]
  Bad short file name (.).
  Auto-renaming it.
  Renamed to FSCK0000.000
```

As those patches point out:

 * https://lists.gnu.org/archive/html/info-mtools/2014-08/msg00000.html
 * https://lists.gnu.org/archive/html/info-mtools/2018-10/msg00004.html

Though we're left with a bunch of errors, which I believe were masked by the previous.

```
/[...]/.
  Start (0) does not point to parent (___)
```
