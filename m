From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyo3-pack: 0.3.8 -> 0.5.0
Date: Tue, 19 Feb 2019 08:18:42 +0000
Message-ID: <56032.c465031889@nixpkgs.nixlore.dev>
In-Reply-To: <56032@nixpkgs.nixlore.dev>
References: <56032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56032#issuecomment-465031889
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this change does not work on (my) darwin (macOS 10.14.3):

~~~
$ pyo3-pack 
dyld: Library not loaded: @rpath/libproc_macro-d4266636a11dd50a.dylib
  Referenced from: /nix/store/r6zm9vv1lygq3faw35mahxrcs7l3nxl6-pyo3-pack-0.5.0/bin/pyo3-pack
  Reason: image not found
Abort trap: 6
~~~

It seems that it tries to dynamically link the dependent crates:

~~~
$ otool -L `which pyo3-pack`
/nix/store/r6zm9vv1lygq3faw35mahxrcs7l3nxl6-pyo3-pack-0.5.0/bin/pyo3-pack:
	@rpath/libproc_macro-d4266636a11dd50a.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libsyntax-8e769437e3648ad4.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/librustc_target-7ff8eedff7ca3637.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/librustc_errors-5a0caaf966aacf01.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libsyntax_pos-cdcb6ed983a20bc1.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libarena-b7aab6b6a5bea115.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/librustc_data_structures-1084c8bd030620f2.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/librustc_cratesio_shim-d3f5d7e303f42eb8.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libgraphviz-83eb64cca0343abc.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libserialize-0bd1112a715df097.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libstd-6ee24e3247ed8c3c.dylib (compatibility version 0.0.0, current version 0.0.0)
	/System/Library/Frameworks/Security.framework/Versions/A/Security (compatibility version 1.0.0, current version 58286.240.4)
	/nix/store/0bi9n2vchd9ddf8xnris9rsfaflf18ml-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1226.10.1)
	/nix/store/0bi9n2vchd9ddf8xnris9rsfaflf18ml-Libsystem-osx-10.11.6/lib/libresolv.9.dylib (compatibility version 1.0.0, current version 1.0.0)
~~~

The version that is currently in nixpkgs still seems to build and work without problems.
