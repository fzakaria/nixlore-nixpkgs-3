From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf fails in chromium 56 build with widevine plugin
Date: Fri, 17 Feb 2017 12:42:44 +0000
Message-ID: <22333.c280639305@nixpkgs.nixlore.dev>
In-Reply-To: <22333@nixpkgs.nixlore.dev>
References: <22333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22333#issuecomment-280639305
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like an actual problem with the binary. As the assertion points out, the section headers and the dynamic section specify different address for the string table:
```
  [ 3] .dynstr           STRTAB           0000000000002cc0  00002cc0
       0000000000002048  0000000000000000   A       0     0     1
...
 0x0000000000000005 (STRTAB)             0x54b838
```
The address 0x2cc0 is correct, while 0x54b838 looks wrong. The STRSZ entry also looks wrong.

Also:
```
$ readelf  -a ./libwidevinecdm.so > /dev/null
readelf: Warning: Corrupt note: only 4 bytes remain, not enough for a full note
```

So this binary looks pretty fishy. However, I've removed the assertion from patchelf since patchelf doesn't really care whether DT_STRTAB is correct.
