From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Mon, 25 Mar 2019 23:14:01 +0000
Message-ID: <57947.c476412837@nixpkgs.nixlore.dev>
In-Reply-To: <57947@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#issuecomment-476412837
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some `@rpath` left in a couple of libraries that aren't fixed by `fixDarwinDylibNames`:

```
% otool -L libmkl_intel_thread.dylib libmkl_tbb_thread.dylib 
libmkl_intel_thread.dylib:
	/nix/store/gfqn224m0vdj280vynl0g49smka4qdz6-mkl-2019.0.117/lib/libmkl_intel_thread.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libiomp5.dylib (compatibility version 5.0.0, current version 5.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
libmkl_tbb_thread.dylib:
	/nix/store/gfqn224m0vdj280vynl0g49smka4qdz6-mkl-2019.0.117/lib/libmkl_tbb_thread.dylib (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libtbb.dylib (compatibility version 0.0.0, current version 0.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
```

This can be fixed with `install_name_tool -change`. `libiomp5.dylib` is part of the `mkl` package, but `libtbb.dylib` is in a separate one (`tbb`) and needs to be added as a dependency of `mkl`.
