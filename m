From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [python] ctypes.util.find_library should return full path to the library
Date: Fri, 13 Jan 2017 09:30:42 +0000
Message-ID: <7307.c272399099@nixpkgs.nixlore.dev>
In-Reply-To: <7307@nixpkgs.nixlore.dev>
References: <7307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7307#issuecomment-272399099
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> perhaps a special env variable PY_CTYPES_LIBPATH, to look for libs inside that path. Similar to LD_LIBRARY_PATH, but not LD_LIBRARY_PATH.

> We could use http://linux.die.net/man/8/ldconfig to generate the cache at build time. find_library then uses ldconfig -p to get the available paths.

Both are interesting options.

`dlopen` is called during runtime. If we somehow want to hardcode the paths, we need to make sure all calls to `dlopen` are executed during the build. Otherwise, the libraries need to be found during runtime by the interpreter or whichever application is using the Python library.

So, if we consider the ldconfig cache, then the cache has to be available during runtime, and the interpreter has to be able to find it. As soon as we put packages together in say an env we end up with multiple caches, so we would have to rebuild the cache as well.

We should be able to patch the interpreter to load an environment variable that points to the cache. Then we can build the cache 1) whenever we build a Python package and 2) when we build an env.

A downside is that when building a cache all `buildInputs` would become runtime dependencies because they're listed in the cache. Furthermore, `ldconfig` in `python.buildEnv` is only passed a list of caches. Therefore, we might also need an environment variable `NIX_PY_CTYPES_LIBPATH` which files are added to a `ld.so.conf` file that is then used by `ldconfig`.

So, we patch Python to check for `NIX_PY_CTYPES_LIBPATH` and then `buildPythonPackage` and `python.buildEnv` 
1. check for `NIX_PY_CTYPES_LIBPATH`. If it exists, create a `/nix/ld.so.conf` file
2. if  `/nix/ld.so.conf` exists, build the cache `ldconfig -C `NIX_PY_LDCONFIG_CACHE -f /nix/ld.so.conf`, and set `NIX_PY_LDCONFIG_CACHE=$out/nix/nix-py-ldconfig-cache;` Note that `/nix/ld.so.conf` of dependencies should also be taken into account, so maybe its just better to add these libraries to `propagatedBuildInputs`.
3. Now the interpreter can find the cache during build time.
4. For runtime we support *only* `python.buildEnv` where we rebuild the cache and again set `NIX_PY_CTYPES_LIBPATH`
