From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIMP 2.10
Date: Wed, 18 Apr 2018 09:15:05 +0000
Message-ID: <37915.c382320791@nixpkgs.nixlore.dev>
In-Reply-To: <37915@nixpkgs.nixlore.dev>
References: <37915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37915#issuecomment-382320791
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Missing fast-path babl conversion detected, Implementing missing babl fast paths
accelerates GEGL, GIMP and other software using babl, warnings are printed on
first occurance of formats used where a conversion has to be synthesized
programmatically by babl based on format description

*WARNING* missing babl fast path(s): "R'G'B' double" to "CIE Lab double"
Traceback (most recent call last):
  File "/nix/store/7zw5c9kdry6mqb2b7l860yk870fsdzcb-gimp-2.10.0-RC2/lib/gimp/2.0/plug-ins/python-console/.python-console.py-wrapped", line 20, in <module>
    from gimpfu import *
  File "/nix/store/7zw5c9kdry6mqb2b7l860yk870fsdzcb-gimp-2.10.0-RC2/lib/gimp/2.0/python/gimpfu.py", line 76, in <module>
    import gimp
ImportError: libgegl-0.3.so.0: cannot open shared object file: No such file or directory
result/bin/gimp: LibGimpBase-WARNING: gimp: gimp_wire_read(): error
```
Edit: The latter is caused by GEGL missing from `RPATH`:
```
$ patchelf --print-rpath result/lib/gimp/2.0/python/gimp.so
/nix/store/7zw5c9kdry6mqb2b7l860yk870fsdzcb-gimp-2.10.0-RC2/lib:/nix/store/azxcljz7prb2qm36andkfc7zqzccb4ks-glib-2.56.0/lib:/nix/store/3b3wf4bpxgf6dxy1v6g85rp5971mqd79-libjpeg-turbo-1.5.3/lib:/nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib
```
