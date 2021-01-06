From: "fluffynukeit" <fluffynukeit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [python] ctypes.util.find_library should return full path to the library
Date: Wed, 06 Jan 2021 19:08:09 +0000
Message-ID: <7307.c755533363@nixpkgs.nixlore.dev>
In-Reply-To: <7307@nixpkgs.nixlore.dev>
References: <7307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7307#issuecomment-755533363
X-GitHub-Login: fluffynukeit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also trying to fix the a find_library call in a python package, for libsnd.  Like @michaelcadilhac , setting `DYLD_LIBRARY_PATH` has no effect.

```
in pkgs.mkShell {
  buildInputs = [ 
    myenv
    pkgs.ffmpeg
    pkgs.libsndfile
  ];
  DYLD_LIBRARY_PATH="${pkgs.libsndfile}/lib";
}
```


```
DYLD_LIBRARY_PATH=/nix/store/pbx64k731w2r2501y500r8n5fxy6m91r-libsndfile-1.0.30-bin/lib
```
```
OSError: cannot load library 'libsndfile.so.1': libsndfile.so.1: cannot open shared object file: No such file or directory
```
Edit: I am using mach-nix, and the problem was that I had configured mach-nix (as default) to prioritize wheel and sdist packages.  Instead, the nixpkgs version of pysoundfile already handles patching to find libsndfile.  I just had to add this to my mach-nix.mkPython arguments: `providers.soundfile = "nixpkgs";`

I am still running into the problem for other python packages using dlopen, though, specifically ones utilizing opencl.
