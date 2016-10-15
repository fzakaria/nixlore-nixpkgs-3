From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils does not use C++ compiler on darwin
Date: Sat, 15 Oct 2016 22:07:27 +0000
Message-ID: <18729.c254014006@nixpkgs.nixlore.dev>
In-Reply-To: <18729@nixpkgs.nixlore.dev>
References: <18729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18729#issuecomment-254014006
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl: I was trying your two patches from a week ago. After quite a bit of compiling gdal finished. However when I try to execute `gdalinfo` it can't find the `libgeotiff` dylib. Somehow the rpath for that library didn't get embedded. I have no idea why.

The final linking command for `gdalinfo` looks something like this:

```
libtool: link: c++ .libs/gdalinfo_bin.o -o .libs/gdalinfo  /private/var/folders/32/gwsrf2s172s9p42gsqs1zqfm0000gn/T/nix-build-gdal-2.1.1.drv-0/gdal-2.1.1/.libs/libgdal.dylib 
-L/nix/store/hg49297ph8ka5x3lx896m3klbkaazh8j-proj-4.9.2/lib 
-L/nix/store/72mi8la0cg98pjprwxmvvdp1bdwrrrzl-geos-3.5.0/lib 
-L/nix/store/yqx7lv5cxwdv29v2i0d5ps2pyh1hgzlg-netcdf-4.3.3.1/lib 
-L/nix/store/rxm5iqkynnnckmjha70sbw6xnhiwq67d-libjpeg-8d-dev 
-L/nix/store/rxm5iqkynnnckmjha70sbw6xnhiwq67d-libjpeg-8d-dev/lib 
-L/nix/store/13s6n02pgwvwychwwc3s9iz3j5a265sx-libgeotiff-1.2.5/lib 
-L/nix/store/dx69sfl992bmyrnhcl12zb00syfdmr8x-libtiff-4.0.6-dev/lib 
-L/nix/store/lkisshl29v4zq8xrv22wddp3rx3mrpvw-libpng-apng-1.6.23-dev 
-L/nix/store/lkisshl29v4zq8xrv22wddp3rx3mrpvw-libpng-apng-1.6.23-dev/lib 
-L/nix/store/7ajhiwbffps2srympaldcsiam1nyjwla-postgresql-9.5.4-lib/lib 
-L/nix/store/qx7fq8d4ldm2ccjpiz3xrjscrp9mcf2d-zlib-1.2.8-dev 
-L/nix/store/qx7fq8d4ldm2ccjpiz3xrjscrp9mcf2d-zlib-1.2.8-dev/lib 
-L/nix/store/w5q28p6vs9k6lkg5hfiv1jxwz51f8p3c-curl-7.50.1/lib 
-L/nix/store/w1xbljnilqnq6zihsfqws0jvs7jglfd9-openssl-1.0.2h/lib 
-L/nix/store/lw7dlv5q2n874rj8sh2jhm22v58b03ik-libssh2-1.7.0/lib 
-L/nix/store/hqdyzlsdf40cjfp0z3rypmy4f4v2mxh5-mariadb-client-10.1.16/lib /nix/store/hg49297ph8ka5x3lx896m3klbkaazh8j-proj-4.9.2/lib/libproj.dylib
/nix/store/72mi8la0cg98pjprwxmvvdp1bdwrrrzl-geos-3.5.0/lib/libgeos_c.dylib
/nix/store/72mi8la0cg98pjprwxmvvdp1bdwrrrzl-geos-3.5.0/lib/libgeos.dylib
/nix/store/yqx7lv5cxwdv29v2i0d5ps2pyh1hgzlg-netcdf-4.3.3.1/lib/libnetcdf.dylib -lhdf5_hl -lm -lhdf5 -ljpeg -lgeotiff -ltiff -lpng -lpq -lpthread -ldl
/nix/store/w5q28p6vs9k6lkg5hfiv1jxwz51f8p3c-curl-7.50.1/lib/libcurl.dylib
/nix/store/lw7dlv5q2n874rj8sh2jhm22v58b03ik-libssh2-1.7.0/lib/libssh2.dylib -lmysqlclient -lz -lssl -lcrypto
```

Interestingly enough, all geotiff is listed as `L/nix/store/13s6n02pgwvwychwwc3s9iz3j5a265sx-libgeotiff-1.2.5/lib` `-lgeotiff`, but not as `dylib` here, which seems to cause this problem.
