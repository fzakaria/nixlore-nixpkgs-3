From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Wed, 05 May 2021 04:27:53 +0000
Message-ID: <17162.c832403220@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-832403220
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-827584046

> * The `UE4Edtior` executable has weird rpaths for some reason and can't find the bundled shared libraries.

`UE4Editor` actually didn't have weird rpaths, but 40 other shared libraries did. `${ORIGIN}`s in those shared libraries were prefixed by backslashes for some reason.
```
$ readelf -a libUE4Editor-ActorPickerMode.so | grep RUNPATH
 0x000000000000001d (RUNPATH)            Library runpath: [${ORIGIN}:${ORIGIN}/..:${ORIGIN}/../../../Engine/Binaries/ThirdParty/Qualcomm/Linux:${ORIGIN}/../../../Engine/Binaries/ThirdParty/OpenVR/OpenVRv1_5_17/linux64:${ORIGIN}/../../../Engine/Binaries/ThirdParty/PhysX3/Linux/x86_64-unknown-linux-gnu]

$ readelf -a libUE4Editor-CinematicCamera.so | grep RUNPATH
 0x000000000000001d (RUNPATH)            Library runpath: [\${ORIGIN}:\${ORIGIN}/..:\${ORIGIN}/../../../Engine/Binaries/ThirdParty/Qualcomm/Linux:\${ORIGIN}/../../../Engine/Binaries/ThirdParty/OpenVR/OpenVRv1_5_17/linux64:\${ORIGIN}/../../../Engine/Binaries/ThirdParty/PhysX3/Linux/x86_64-unknown-linux-gnu]
```
This was addressed by <https://github.com/yvt/nixpkgs/commit/a89cfffaaf94e450d9b265b7ba3946f67b651e59>

> (`-preferAMD` is needed to prefer GPU over software rendering, but this could be only specific to my machine.)

It seems to be specific to systems with no discrete GPUs and llvmpipe listed as GPU0. Reported as Case # 00318899
