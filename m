From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: Remove $LD_LIBRARY_PATH handling
Date: Sun, 04 Feb 2018 08:27:42 +0000
Message-ID: <34259.c362889873@nixpkgs.nixlore.dev>
In-Reply-To: <34259@nixpkgs.nixlore.dev>
References: <34259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34259#issuecomment-362889873
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, that's exactly the problem that the above commit was supposed to fix. Running `nix-shell -A awesome --run "LD_DEBUG=all lua -e 'print(require(\"lgi\").cairo)' 2>&1 | grep -20 --color=yes cairo"` (which is basically what awesome is doing during build) results in (shortened output):
```
     15512:	file=libcairo.so.2 [0];  dynamically loaded by /nix/store/9bjbfcwb73ayga2bm3p0crzfa1nfzmb7-glib-2.54.3/lib/libgmodule-2.0.so.0 [0]
     15512:	find library=libcairo.so.2 [0]; searching
     15512:	 search path=/run/opengl-driver/lib		(LD_LIBRARY_PATH)
     15512:	  trying file=/run/opengl-driver/lib/libcairo.so.2
     15512:	 search path=/nix/store/9bjbfcwb73ayga2bm3p0crzfa1nfzmb7-glib-2.54.3/lib:/nix/store/gk32wn30cyi86ndxr1dk2fjvg9a27kcl-pcre-8.41/lib		(RUNPATH from file /nix/store/f0lrj03v3ccmzcbi79czsy6ndviisx7g-lgi-0.9.1/lib/lua/5.2/lgi/corelgilua51.so)
     15512:	  trying file=/nix/store/9bjbfcwb73ayga2bm3p0crzfa1nfzmb7-glib-2.54.3/lib/libcairo.so.2
     15512:	  trying file=/nix/store/gk32wn30cyi86ndxr1dk2fjvg9a27kcl-pcre-8.41/lib/libcairo.so.2
     15512:	 search path=/nix/store/4h0allsz28x9mdirzb4wv51algacxzr7-glibc-2.26-131/lib		(system search path)
     15512:	  trying file=/nix/store/4h0allsz28x9mdirzb4wv51algacxzr7-glibc-2.26-131/lib/libcairo.so.2
     15512:	 search cache=/nix/store/4h0allsz28x9mdirzb4wv51algacxzr7-glibc-2.26-131/etc/ld.so.cache
     15512:	 search path=/nix/store/4h0allsz28x9mdirzb4wv51algacxzr7-glibc-2.26-131/lib		(system search path)
     15512:	  trying file=/nix/store/4h0allsz28x9mdirzb4wv51algacxzr7-glibc-2.26-131/lib/libcairo.so.2
     15512:	
lua: ...ndviisx7g-lgi-0.9.1/share/lua/5.2/lgi/override/cairo.lua:31: attempt to index field '_module' (a nil value)
stack traceback:
	...ndviisx7g-lgi-0.9.1/share/lua/5.2/lgi/override/cairo.lua:31: in main chunk
	[C]: in function 'require'
	...czsy6ndviisx7g-lgi-0.9.1/share/lua/5.2/lgi/namespace.lua:176: in function <...czsy6ndviisx7g-lgi-0.9.1/share/lua/5.2/lgi/namespace.lua:148>
	(...tail calls...)
	(command line):1: in main chunk
	[C]: in ?
```
So, once again, this fails to find `libcairo.so.2`. Why did this work previously?!?
