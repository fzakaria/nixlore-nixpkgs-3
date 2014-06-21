From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent build failures, .la files missing libdirs
Date: Sat, 21 Jun 2014 09:47:05 +0000
Message-ID: <3014.c46749227@nixpkgs.nixlore.dev>
In-Reply-To: <3014@nixpkgs.nixlore.dev>
References: <3014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3014#issuecomment-46749227
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/6b4iikgzaxyxic0j4ghzb1by8444gcx1-libcanberra-0.30/lib/libcanberra.la:dependency_libs='
 -L/nix/store/6gfmhkis5fm4dz1a2kyi0i4k3zdnkpzl-libvorbis-1.3.4/lib 
/nix/store/6gfmhkis5fm4dz1a2kyi0i4k3zdnkpzl-libvorbis-1.3.4/lib/libvorbisfile.la 
/nix/store/6gfmhkis5fm4dz1a2kyi0i4k3zdnkpzl-libvorbis-1.3.4/lib/libvorbis.la -logg -lltdl -lm'
```

It's missing something like which was present in the previous versions:

```
-L/nix/store/fpfkgr6xm7clanjpzm1lrxfzxvx9g59f-libogg-1.3.1/lib 
/nix/store/fpfkgr6xm7clanjpzm1lrxfzxvx9g59f-libogg-1.3.1/lib/libogg.la
```

Would this be a problem introduced by pkg-config or whatelse? @vcunat @edolstra 

The libogg .la file has no particular difference, except the version bump.
