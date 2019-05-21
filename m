From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [19.03] firefox 66.0.5 -> 67.0, firefox-bin: 66.0.5 -> 67.0, firefox-esr-60: 60.6.3esr -> 60.7.0esr
Date: Tue, 21 May 2019 16:39:02 +0000
Message-ID: <61765.c494467133@nixpkgs.nixlore.dev>
In-Reply-To: <61765@nixpkgs.nixlore.dev>
References: <61765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61765#issuecomment-494467133
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-shell -p nix-review --run "nix-review wip"` overnight and it stalled with 
`[1/2390/2394 built (70 failed), 6071 copied (2 failed) (27270.7/27294.1 MiB), 7810.1 MiB DL]`

the last error message was
```
/nix/store/2dfjlvp38xzkyylwpavnh61azi0d168b-binutils-2.31.1/bin/ld: cannot open output file /build/CNTK/build/lib/Cntk.ImageWriter-2.4.so: No such file or directory
  collect2: error: ld returned 1 exit status
  make[1]: *** [Makefile:1045: /build/CNTK/build/lib/Cntk.ImageWriter-2.4.so] Error 1
  rm Source/CNTKv2LibraryDll/proto/CNTK.pb.cc Source/CNTKv2LibraryDll/tensorboard/tensorboard.pb.cc Source/CNTKv2LibraryDll/proto/onnx/protobuf/onnx-ml.pb.cc
  make[1]: Leaving directory '/build/CNTK'
  make: *** [Makefile:6: all] Error 2
cannot build derivation '/nix/store/6c4gw4irnnjnzzn6yy2dhd7lvwn5d9ym-python2.7-CNTK-2.4.drv': 1 dependencies couldn't be built
```
