From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex fails to start due to permissions problem
Date: Tue, 21 Mar 2017 19:31:33 +0000
Message-ID: <24090.c288192706@nixpkgs.nixlore.dev>
In-Reply-To: <24090@nixpkgs.nixlore.dev>
References: <24090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24090#issuecomment-288192706
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem appears to be the lack of `patchelf`'ing the shared libraries themselves, so libstdc++ never apppears on their rpath.  Here's the tail of what's produced with `LD_DEBUG=all`:

```
     17099:	file=libstdc++.so.6 [0];  needed by /nix/store/d92jbixghazz4lqcg1i562smfkhnvhx0-plex-1.5.0.3501/usr/lib/plexmediaserver/libavcodec.so.57 [0]
     17099:	find library=libstdc++.so.6 [0]; searching
     17099:	 search cache=/nix/store/vn6fkjnfps37wa82ri4mwszwvnnan6sk-glibc-2.25/etc/ld.so.cache
     17099:	 search path=/nix/store/vn6fkjnfps37wa82ri4mwszwvnnan6sk-glibc-2.25/lib		(system search path)
     17099:	  trying file=/nix/store/vn6fkjnfps37wa82ri4mwszwvnnan6sk-glibc-2.25/lib/libstdc++.so.6
     17099:	
/nix/store/d92jbixghazz4lqcg1i562smfkhnvhx0-plex-1.5.0.3501/usr/lib/plexmediaserver/Plex Media Server: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```

**EDIT** I see that in the service it sets LD_LIBRARY_PATH which is presumably an attempt to fix the library issue.  It still seems the package should be able to execute not as a service, but I suspect that means the service fails to run for a different reason than it appeared.

Quick-n-dirty change that patches the libraries:
```
    find $out/usr/lib/plexmediaserver -type f -name "*.so.*" -print -exec \
      patchelf --set-rpath "$out/usr/lib/plexmediaserver" '{}' \;
```
