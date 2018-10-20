From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Sat, 20 Oct 2018 20:53:24 +0000
Message-ID: <46020.c431617225@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-431617225
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The RPATH length should definitely cause no issues silently, since we [check](https://github.com/NixOS/nixpkgs/blob/80906eb858eaf6aa6ba2ea981cb30a9fa06f6bc3/pkgs/development/tools/build-managers/meson/fix-rpath.patch#L30) if the newly created RPATH is no longer than the old one.

One thing I noticed with my [debug patch](https://github.com/NixOS/nixpkgs/files/2498327/meson-debug.patch.txt) is that the old rpaths contain things like `$ORIGIN/../../../../nix/store/qf5z8hvvapnmj1i2pcl2zp0plq3c2cdh-libcap-2.25-lib/lib`. It does not affect anything, though, since nixpkgs will add the linked libraries to rpath anyway. Coincidentally, upstream has just merged a [fix](https://github.com/mesonbuild/meson/pull/4381), so I have partially backported it.

I still cannot reproduce the issue with extra-utils, but I noticed a curious thing: 

```ShellSession
$ patchelf --print-rpath $(nix-build -I nixpkgs=$PWD extrautils.nix)/lib/libacl.so.1
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-attr-2.4.47/lib:/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.27/lib
```

Maybe that is why I am not experiencing the issue.
