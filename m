From: "mardukbp" <mardukbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXmacs 1.99.7 build fails when running configure script
Date: Tue, 24 Jul 2018 12:35:09 +0000
Message-ID: <44035.c407390667@nixpkgs.nixlore.dev>
In-Reply-To: <44035@nixpkgs.nixlore.dev>
References: <44035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44035#issuecomment-407390667
X-GitHub-Login: mardukbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this problem adding

```
   preConfigure = ''
     patchShebangs ./configure
   '';
```

to `default.nix`.

Now the build fails with

```
configure: Guile version 1.8
configure: Guile data path: /nix/store/0nbjjygn53s1s0qii8ddim0qkd694zih-guile-1.8.8/share/guile/1.8
checking gh.h usability... no
checking gh.h presence... no
checking for gh.h... no
configure: error: It seems that guile-config does not provide the right parameters.
    Consult the config.log for error details and check your guile installation
builder for '/nix/store/hxs35zk0br0gvmmc5g3cglsq5yzxrvmy-TeXmacs-1.99.7.drv' failed with exit code 1
error: build of '/nix/store/hxs35zk0br0gvmmc5g3cglsq5yzxrvmy-TeXmacs-1.99.7.drv' failed
```

Which is strange because running `nix-shell -p guile_1_8` and then `guile-config info guileversion` returns 1.8.8 not 1.8. Moreover `gh.h` is certainly not missing.

This is the same problem reported in issue #32115.
