From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: don't set dontPatchELF
Date: Mon, 11 Feb 2019 21:05:46 +0000
Message-ID: <55566.c462493951@nixpkgs.nixlore.dev>
In-Reply-To: <55566@nixpkgs.nixlore.dev>
References: <55566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55566#issuecomment-462493951
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I don't know as well. @tadfisher any light on this topic?

I've run `diffoscope` on build with and without this flag, and here is main difference
```
│ ├── zoom-us
│ │ ├── zoom
│ │ │ ├── readelf --wide --decompress --hex-dump=.dynstr {}
│ │ │ │ @@ -3803,16 +3803,16 @@
│ │ │ │    0x0040e3f0 6e64007a 4572726f 7200677a 74656c6c nd.zError.gztell
│ │ │ │    0x0040e400 36340067 7a636c6f 73655f77 00646566 64.gzclose_w.def
│ │ │ │    0x0040e410 6c617465 436f7079 00696e66 6c617465 lateCopy.inflate
│ │ │ │    0x0040e420 5072696d 6500677a 7365656b 00677a65 Prime.gzseek.gze
│ │ │ │    0x0040e430 72726f72 00676574 5f637263 5f746162 rror.get_crc_tab
│ │ │ │    0x0040e440 6c650067 7a676574 73005f65 64617461 le.gzgets._edata
│ │ │ │    0x0040e450 005f5f62 73735f73 74617274 005f656e .__bss_start._en
│ │ │ │ -  0x0040e460 64002f6f 70742f51 74352e39 2e362f35 d./opt/Qt5.9.6/5
│ │ │ │ -  0x0040e470 2e392e36 2f676363 5f36342f 6c696200 .9.6/gcc_64/lib.
│ │ │ │ +  0x0040e460 64000058 58585858 58585858 58585858 d..XXXXXXXXXXXXX
│ │ │ │ +  0x0040e470 58585858 58585858 58585858 58585800 XXXXXXXXXXXXXXX.
│ │ │ │    0x0040e480 5f5a4e31 34516d6c 4d656574 696e6749 _ZN14QmlMeetingI
│ │ │ │    0x0040e490 6e666f32 33736967 5f736c6f 774e5646 nfo23sig_slowNVF
│ │ │ │    0x0040e4a0 436f756e 74436861 6e676564 4576005f CountChangedEv._
│ │ │ │    0x0040e4b0 5a4e3131 4d657373 61676549 74656d31 ZN11MessageItem1
│ │ │ │    0x0040e4c0 37736967 5f617661 74617243 68616e67 7sig_avatarChang
│ │ │ │    0x0040e4d0 65644576 005f5a4e 31334665 61747572 edEv._ZN13Featur
│ │ │ │    0x0040e4e0 654f7074 696f6e32 35736967 5f6a6f69 eOption25sig_joi
```
So, all patchelf do here is remove `/opt/Qt5.9.6/...` ref. So, I don't understand how do you get your problem. It's more like you've removed the interpreter, or garbage collected it and trying to start some old checkout of Zoom...
