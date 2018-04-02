From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT version mismatch error
Date: Mon, 02 Apr 2018 12:48:01 +0000
Message-ID: <37864.c377922272@nixpkgs.nixlore.dev>
In-Reply-To: <37864@nixpkgs.nixlore.dev>
References: <37864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37864#issuecomment-377922272
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, this is only a problem if you actually have multiple Qt versions *installed*. Old versions in the store are safe. If anyone has a test case showing otherwise, I will take a look.

On our end, there are two possible solutions. First, hardcode all plugin paths; I have a [branch](https://github.com/ttuegel/nixpkgs/tree/feature/qt-5/hermetic) for this, but some things still don't work right, like input methods and themes. I haven't pushed that branch to completion because I don't think those things ever *can* work right. The second option is to override the Qt libraries through `LD_LIBRARY_PATH` like we do with libGL, i.e. link to `/run/qt-5/lib`. If we go that way, it will break Qt applications outside NixOS and draw the ire of the many people who have fought for years *against* the libGL hack. The advantage of the second option is that it will bring us in line with literally every other Linux distribution.

The hard truth is that the Qt philosophy of ABI compatibility and dynamic linking is completely incompatible with the Nix philosophy of static-dynamic linking. At this point, the only real resolution I can see is waiting for Snap or Flatpak to be available on NixOS.
