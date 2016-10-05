From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: darwin compatibility
Date: Wed, 05 Oct 2016 20:53:31 +0000
Message-ID: <19261.c251796241@nixpkgs.nixlore.dev>
In-Reply-To: <19261@nixpkgs.nixlore.dev>
References: <19261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19261#issuecomment-251796241
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc My test with building with two `pythonPackage`s seems to have worked. After changing the opencv3 package to support that, I was able to do,

```
nix-shell --pure -p python35Packages.opencv3
$ python3
Python 3.5.2 (default, Oct  1 2016, 17:04:44) 
[GCC 4.2.1 Compatible Clang 3.7.1 (tags/RELEASE_371/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import cv2
>>> cv2.__version__
'3.1.0'
>>> 
```

with the caveat that my `PYTHONPATH` had a python 2.7 reference that `--pure` didn't get rid of so I had to manually prune that off.

So my suggestion above works, but it does unconditionally pull `python27Packages` into the `opencv3` build.
