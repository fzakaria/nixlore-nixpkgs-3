From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Tue, 27 Apr 2021 12:54:48 +0000
Message-ID: <17162.c827584046@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-827584046
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@3noch I just started updating the Nix code to reflect my local changes: <https://github.com/yvt/nixpkgs/commit/7da154cf22ef59b49350193d883ca197fbe97570>

There are some things left to do:

 - `libstdc++` and `libudev` need to be added to `LD_LIBRARY_PATH`.
 - The `UE4Edtior` executable has weird rpaths for some reason and can't find the bundled shared libraries.
```
$ patchelf --print-rpath /nix/store/ihawlh2vj77mlywjlzy28ccmrz62wl07-ue4-4.26.1/share/UnrealEngine/Engine/Binaries/Linux/UE4Editor
${ORIGIN}:${ORIGIN}/..:${ORIGIN}/../../../Engine/Binaries/ThirdParty/Qualcomm/Linux:${ORIGIN}/../../../Engine/Binaries/ThirdParty/OpenVR/OpenVRv1_5_17/linux64:${ORIGIN}/../../../Engine/Binaries/ThirdParty/PhysX3/Linux/x86_64-unknown-linux-gnu

$ /nix/store/ihawlh2vj77mlywjlzy28ccmrz62wl07-ue4-4.26.1/bin/UE4Editor
./UE4Editor: error while loading shared libraries: libUE4Editor-AssetTagsEditor.so: cannot open shared object file: No such file or directory
```
The editor seems to be operational but, as the above things are missing, still needs additional `LD_LIBRARY_PATH` paths to be manually given. (`-preferAMD` is needed to prefer GPU over software rendering, but this could be only specific to my machine.) To launch the editor:
```
$ UE4=/nix/store/ihawlh2vj77mlywjlzy28ccmrz62wl07-ue4-4.26.1
$ env LD_LIBRARY_PATH=/nix/store/hsw0sq8y0a46fxc2d7krgyr6p5dy71kd-gcc-10.2.0-lib/lib:/nix/store/ixpwj1cxl4rp2qbyn0s2h4k5zj731q7c-systemd-247.6/lib:$UE4/share/UnrealEngine/Engine/Binaries/Linux:$UE4/share/UnrealEngine/Engine/Binaries/Linux/..:$UE4/share/UnrealEngine/Engine/Binaries/Linux/../../../Engine/Binaries/ThirdParty/Qualcomm/Linux:$UE4/share/UnrealEngine/Engine/Binaries/Linux/../../../Engine/Binaries/ThirdParty/OpenVR/OpenVRv1_5_17/linux64:$UE4/share/UnrealEngine/Engine/Binaries/Linux/../../../Engine/Binaries/ThirdParty/PhysX3/Linux/x86_64-unknown-linux-gnu $UE4/bin/UE4Editor -preferAMD
```
