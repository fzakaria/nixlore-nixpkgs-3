From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] protobuf: don't build with -g
Date: Thu, 09 Apr 2020 18:00:44 +0000
Message-ID: <84836.c611668914@nixpkgs.nixlore.dev>
In-Reply-To: <84836@nixpkgs.nixlore.dev>
References: <84836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84836#issuecomment-611668914
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on darwin:
```
# diff -r before/ after/ 
Binary files before/bin/protoc and after/bin/protoc differ
Binary files before/lib/libprotobuf-lite.18.dylib and after/lib/libprotobuf-lite.18.dylib differ
Binary files before/lib/libprotobuf-lite.a and after/lib/libprotobuf-lite.a differ
Binary files before/lib/libprotobuf-lite.dylib and after/lib/libprotobuf-lite.dylib differ
diff -r before/lib/libprotobuf-lite.la after/lib/libprotobuf-lite.la
41c41
< libdir='/nix/store/5vm6cpfhmcdnrp69shllns4qqij213y4-protobuf-3.7.1/lib'
---
> libdir='/nix/store/jd6igaiad4qzjb6salcq7pjgixk2jl2c-protobuf-3.7.1/lib'
Binary files before/lib/libprotobuf.18.dylib and after/lib/libprotobuf.18.dylib differ
Binary files before/lib/libprotobuf.a and after/lib/libprotobuf.a differ
Binary files before/lib/libprotobuf.dylib and after/lib/libprotobuf.dylib differ
diff -r before/lib/libprotobuf.la after/lib/libprotobuf.la
41c41
< libdir='/nix/store/5vm6cpfhmcdnrp69shllns4qqij213y4-protobuf-3.7.1/lib'
---
> libdir='/nix/store/jd6igaiad4qzjb6salcq7pjgixk2jl2c-protobuf-3.7.1/lib'
Binary files before/lib/libprotoc.18.dylib and after/lib/libprotoc.18.dylib differ
Binary files before/lib/libprotoc.a and after/lib/libprotoc.a differ
Binary files before/lib/libprotoc.dylib and after/lib/libprotoc.dylib differ
diff -r before/lib/libprotoc.la after/lib/libprotoc.la
20c20
< dependency_libs=' /nix/store/5vm6cpfhmcdnrp69shllns4qqij213y4-protobuf-3.7.1/lib/libprotobuf.la -lz'
---
> dependency_libs=' /nix/store/jd6igaiad4qzjb6salcq7pjgixk2jl2c-protobuf-3.7.1/lib/libprotobuf.la -lz'
41c41
< libdir='/nix/store/5vm6cpfhmcdnrp69shllns4qqij213y4-protobuf-3.7.1/lib'
---
> libdir='/nix/store/jd6igaiad4qzjb6salcq7pjgixk2jl2c-protobuf-3.7.1/lib'
diff -r before/lib/pkgconfig/protobuf-lite.pc after/lib/pkgconfig/protobuf-lite.pc
1c1
< prefix=/nix/store/5vm6cpfhmcdnrp69shllns4qqij213y4-protobuf-3.7.1
---
> prefix=/nix/store/jd6igaiad4qzjb6salcq7pjgixk2jl2c-protobuf-3.7.1
diff -r before/lib/pkgconfig/protobuf.pc after/lib/pkgconfig/protobuf.pc
1c1
< prefix=/nix/store/5vm6cpfhmcdnrp69shllns4qqij213y4-protobuf-3.7.1
---
> prefix=/nix/store/jd6igaiad4qzjb6salcq7pjgixk2jl2c-protobuf-3.7.1
```
