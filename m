From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [don't merge] icedtea7: Update from 2.4.7 -> 2.5.2
Date: Mon, 01 Sep 2014 17:58:06 +0000
Message-ID: <3923.c54082359@nixpkgs.nixlore.dev>
In-Reply-To: <3923@nixpkgs.nixlore.dev>
References: <3923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3923#issuecomment-54082359
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks, it looks like many of the JRE's .so files and some binaries end up with the RPATH and RUNPATH headers pointing to the JDK's output:

```
$ readelf -d /nix/store/m4pqkjqnv1k4sqcay9yqpgsc2n0drc63-icedtea7-2.5.2-jre/lib/icedtea/jre/lib/amd64/libattach.so 

Dynamic section at offset 0x2258 contains 33 entries:
  Tag        Type                         Name/Value
(...) 
0x000000000000000e (SONAME)             Library soname: [libattach.so]
 0x000000000000000f (RPATH)              Library rpath: [$ORIGIN:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/jre/lib/amd64:/nix/store/ywxpkmy9kagcsvbjjhi46pr4xwpd6sfm-glibc-2.19/lib:/nix/store/55dq9x8wggvd75ci0xv7asamk8dzsp3i-gcc-4.8.3/lib64:/nix/store/55dq9x8wggvd75ci0xv7asamk8dzsp3i-gcc-4.8.3/lib]
 0x000000000000001d (RUNPATH)            Library runpath: [$ORIGIN:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/jre/lib/amd64:/nix/store/ywxpkmy9kagcsvbjjhi46pr4xwpd6sfm-glibc-2.19/lib:/nix/store/55dq9x8wggvd75ci0xv7asamk8dzsp3i-gcc-4.8.3/lib64:/nix/store/55dq9x8wggvd75ci0xv7asamk8dzsp3i-gcc-4.8.3/lib]
(...)
```

Any idea how to fix this?
