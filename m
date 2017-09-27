From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Wed, 27 Sep 2017 11:36:21 +0000
Message-ID: <29392.c332493269@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-332493269
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried relying on https://github.com/NixOS/nixpkgs/pull/28444#issuecomment-324033323 instead of patching rpath but that is apparently not enough.

```
$ chrpath --list result/bin/.gnome-shell-wrapped 
result/bin/.gnome-shell-wrapped: RUNPATH=/nix/store/cmj8phgr835nqn85zfashmmk78p9lyj0-mutter-3.26.0/lib/mutter:$ORIGIN/:$ORIGIN/st:XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX:/nix/store/spq13cpmylbcjjjprajrxl7q3zrfmrn4-glib-2.54.0/lib:/nix/store/nqlanpl7m8rhkl338wpmjczndr5i1ri1-pango-1.40.11/lib:/nix/store/3l9qf6w9vnlplmxww3bwfa3kby79g5gb-gtk+3-3.22.19/lib:/nix/store/19mm84gj18d9h33jwgcgnfx9a22lfaz4-at-spi2-atk-2.24.1/lib:/nix/store/a6l0x2ihaddlrpsjhc72h72q3wy5arn3-gjs-1.50.0/lib:/nix/store/jp4yw0zadf8g8217idpznci861x7g12v-gobject-introspection-1.54.0/lib:/nix/store/cmj8phgr835nqn85zfashmmk78p9lyj0-mutter-3.26.0/lib:/nix/store/bwax7l3946zn3l806727sd1fk8ssjgpv-glibc-2.25-49/lib

$ ldd -r result/bin/.gnome-shell-wrapped | grep 'not found'
	libgnome-shell.so => not found
```

The rpath is pretty weird – what does `$ORIGIN` and `XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX` mean?
