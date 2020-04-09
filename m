From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brscan4 scanimage segfault
Date: Thu, 09 Apr 2020 15:10:49 +0000
Message-ID: <84819.c611581587@nixpkgs.nixlore.dev>
In-Reply-To: <84819@nixpkgs.nixlore.dev>
References: <84819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84819#issuecomment-611581587
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work when using `brscan4`:
```
LD_LIBRARY_PATH="/nix/store/qrjn0dxx0qls6ddzdgw5hgd4d4wjj2kb-libusb-1.0.23/lib:$LD_LIBRARY_PATH" scanimage -L
device `brother4:net1;dev0' is a Brother *tijl MFC-6490CW
device `v4l:/dev/video0' is a Noname Integrated Camera: Integrated C virtual device
```
But not when using `brscan3` (which I'm ~writing~ packaging atm because brscan4 doesn't support my scanner model, see https://github.com/NixOS/nixpkgs/issues/84802):
```
 LD_LIBRARY_PATH="/nix/store/qrjn0dxx0qls6ddzdgw5hgd4d4wjj2kb-libusb-1.0.23/lib:$LD_LIBRARY_PATH" scanimage -L
bugchk_free(ptr=(nil))@brother_modelinf.c(473)
[1]    23948 abort (core dumped)  LD_LIBRARY_PATH= scanimage -L
```

That means that I can go on from here, but brscan4 is still broken for me too.
