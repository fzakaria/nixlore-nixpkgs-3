From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gfortran not using symbol versioning?
Date: Sun, 05 Feb 2017 21:25:03 +0000
Message-ID: <22473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22473
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe something is wrong with our gfortran builds. If you look at http://hydra.nixos.org/build/47757902/log/raw, you find:

```
...
checking whether symbol versioning is supported... no
...
```

However, `libblas` is compiled using `gfortran`, but appears to use symbol versioning:

``` 
$ objdump -t /nix/store/wjhhmn9f07sy7f9w4a5m0xkz13n0b13f-blas-3.5.0/lib/libblas.so | grep '@'
0000000000000000       F *UND*	0000000000000000              _gfortran_transfer_character_write@@GFORTRAN_1.4
0000000000000000       F *UND*	0000000000000000              _gfortran_st_write_done@@GFORTRAN_1.0
0000000000000000       F *UND*	0000000000000000              _gfortran_string_len_trim@@GFORTRAN_1.0
0000000000000000       F *UND*	0000000000000000              _gfortran_stop_string@@GFORTRAN_1.0
0000000000000000  w    F *UND*	0000000000000000              __cxa_finalize@@GLIBC_2.2.5
0000000000000000       F *UND*	0000000000000000              cabs@@GLIBC_2.2.5
0000000000000000       F *UND*	0000000000000000              cabsf@@GLIBC_2.2.5
0000000000000000       F *UND*	0000000000000000              _gfortran_transfer_integer_write@@GFORTRAN_1.4
0000000000000000       F *UND*	0000000000000000              _gfortran_st_write@@GFORTRAN_1.0
0000000000000000       F *UND*	0000000000000000              __stack_chk_fail@@GLIBC_2.4
```

Unfortunately, I don't know much about either symbol versioning or fortran. Anybody got some clues what's going wrong here?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22473
