From: "antonsmetanin" <antonsmetanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unity-editor from unity3d cannot find libnss3.so
Date: Sun, 14 Jun 2020 04:49:01 +0000
Message-ID: <86639.c643718105@nixpkgs.nixlore.dev>
In-Reply-To: <86639@nixpkgs.nixlore.dev>
References: <86639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86639#issuecomment-643718105
X-GitHub-Login: antonsmetanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what I originally did to find the root of the problem.
Here's the output:
```
     11617:	find library=libnss3.so [0]; searching
     11617:	 search path=/nix/store/645yd4gr2zvgxd9sjsj7w88f04hwr4f1-unity-editor-2018.3.0xf2/opt/Unity/Editor		(RUNPATH from file /nix/store/645yd4gr2zvgxd9sjsj7w88f04hwr4f1-unity-editor-2018.3.0xf2/opt/Unity/Editor/Unity)
     11617:	  trying file=/nix/store/645yd4gr2zvgxd9sjsj7w88f04hwr4f1-unity-editor-2018.3.0xf2/opt/Unity/Editor/libnss3.so
     11617:	 search cache=/nix/store/jx19wa4xlh9n4324xdl9rjnykd19mmq3-glibc-2.30/etc/ld.so.cache
     11617:	 search path=/nix/store/jx19wa4xlh9n4324xdl9rjnykd19mmq3-glibc-2.30/lib		(system search path)
     11617:	  trying file=/nix/store/jx19wa4xlh9n4324xdl9rjnykd19mmq3-glibc-2.30/lib/libnss3.so
     11617:	
/nix/store/645yd4gr2zvgxd9sjsj7w88f04hwr4f1-unity-editor-2018.3.0xf2/opt/Unity/Editor/Unity: error while loading shared libraries: libnss3.so: cannot open shared object file: No such file or directory
```

If I patchelf libcef.so with the correct RPATH manually, Unity runs but segfaults. I have to set write permissions first, though. Could it be the issue? I tried adding `chmod +w "$1"` to the default.nix file, just before `patchelf --set-rpath "$rpath" "$1"` but it didn't seem to help: the permissions on libcef.so are still 555 after rebuilding, and RPATH is still $ORIGIN.
