From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent build failures, .la files missing libdirs
Date: Sun, 22 Jun 2014 10:17:53 +0000
Message-ID: <3014.c46777199@nixpkgs.nixlore.dev>
In-Reply-To: <3014@nixpkgs.nixlore.dev>
References: <3014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3014#issuecomment-46777199
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry right, the problem in fact seems to be libvorbis:

```
grep ogg /nix/store/6gfmhkis5fm4dz1a2kyi0i4k3zdnkpzl-libvorbis-1.3.4/lib/libvorbis.la
dependency_libs=' -lm -L/nix/store/6gfmhkis5fm4dz1a2kyi0i4k3zdnkpzl-libvorbis-1.3.4/lib -logg'
```

That directory shouldn't be libvorbis, but libogg. There's something weird going on when creating the .la file in libvorbis build system.
Note that older versions also had that libvorbis directory, however some recent change evidently broke this behavior.
