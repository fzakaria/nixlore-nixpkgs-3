From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdk: broken link update
Date: Sat, 23 Nov 2019 20:34:09 +0000
Message-ID: <73984.c557830623@nixpkgs.nixlore.dev>
In-Reply-To: <73984@nixpkgs.nixlore.dev>
References: <73984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73984#issuecomment-557830623
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# nix-prefetch-url "http://swcdn.apple.com/content/downloads/33/36/041-90419-A_7JJ4H9ZHO2/xs88ob5wjz6riz7g6764twblnvksusg4ps/DevSDK_OSX1012.pkg"
[20.5 MiB DL]
path is '/nix/store/hxgqrabm865wl8nglyp6cw2g858nf0b2-DevSDK_OSX1012.pkg'
13xq34sb7383b37hwy076gnhf96prpk1b4087p87xnwswxbrisih
# du /nix/store/10336122d689dkkbs2qax503zf0s7jfq-DevSDK_OSX1012.pkg /nix/store/hxgqrabm865wl8nglyp6cw2g858nf0b2-DevSDK_OSX1012.pkg
21696   /nix/store/10336122d689dkkbs2qax503zf0s7jfq-DevSDK_OSX1012.pkg
21008   /nix/store/hxgqrabm865wl8nglyp6cw2g858nf0b2-DevSDK_OSX1012.pkg
```
Once I extract, the contents appear to be identical:
```
# sha256sum *.pkg                                                                                                         :(
1d5ab086df58e4c357eead63ce4ca0947fa611df2ab293b9641c5f9fc161efe9  10336122d689dkkbs2qax503zf0s7jfq-DevSDK_OSX1012.pkg
30ea9857e79adb7ed03d089015e6cdd72407ed3307780ecf58038db33419b88f  hxgqrabm865wl8nglyp6cw2g858nf0b2-DevSDK_OSX1012.pkg
# for f in *.pkg; do mkdir "$f"-x; pushd "$f"-x; xar -x -f ../$f; popd; done
# ls -R *-x
10336122d689dkkbs2qax503zf0s7jfq-DevSDK_OSX1012.pkg-x:
Bom  PackageInfo  Payload

hxgqrabm865wl8nglyp6cw2g858nf0b2-DevSDK_OSX1012.pkg-x:
Bom  PackageInfo  Payload
# sha256sum *-x/*
df44eefb3e68a17aad30c45b3e391a996ac7e99525f8f62d0b78106061fde1f7  10336122d689dkkbs2qax503zf0s7jfq-DevSDK_OSX1012.pkg-x/Bom
f04d0ee0bedbfbf84c7069251fe4d74db41a92b12e64e5e0b5dbbb10d06977f4  10336122d689dkkbs2qax503zf0s7jfq-DevSDK_OSX1012.pkg-x/PackageInfo
384e7085144eecc9c9977811f8dbd128ecf596275f87d0e6c641c0153495425e  10336122d689dkkbs2qax503zf0s7jfq-DevSDK_OSX1012.pkg-x/Payload
df44eefb3e68a17aad30c45b3e391a996ac7e99525f8f62d0b78106061fde1f7  hxgqrabm865wl8nglyp6cw2g858nf0b2-DevSDK_OSX1012.pkg-x/Bom
f04d0ee0bedbfbf84c7069251fe4d74db41a92b12e64e5e0b5dbbb10d06977f4  hxgqrabm865wl8nglyp6cw2g858nf0b2-DevSDK_OSX1012.pkg-x/PackageInfo
384e7085144eecc9c9977811f8dbd128ecf596275f87d0e6c641c0153495425e  hxgqrabm865wl8nglyp6cw2g858nf0b2-DevSDK_OSX1012.pkg-x/Payload
```
