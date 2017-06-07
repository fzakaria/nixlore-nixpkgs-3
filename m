From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: Add hdf4 support
Date: Wed, 07 Jun 2017 10:56:44 +0000
Message-ID: <26039.c306761036@nixpkgs.nixlore.dev>
In-Reply-To: <26039@nixpkgs.nixlore.dev>
References: <26039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26039#issuecomment-306761036
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
The following tests FAILED:
        127 - HDF_TEST-testhdf-shared (Failed)
        128 - HDF_TEST-buffer-shared (Failed)
        133 - MFHDF_TEST-cdftest-shared (Failed)
        134 - MFHDF_TEST-hdfnctest-shared (Failed)
Errors while running CTest

builder for ‘/nix/store/cmjc162yw5haxd0qws7r2c12hlbvw3za-hdf-4.2.12.drv’ failed with exit code 8
error: build of ‘/nix/store/cmjc162yw5haxd0qws7r2c12hlbvw3za-hdf-4.2.12.drv’ failed
```
Some of the errors that I could find in the log:
```
/build/hdf-4.2.12/build/bin/testhdf-shared: error while loading shared libraries: libhdf.so.4.2.12: cannot open shared object file: No such file or directory
/build/hdf-4.2.12/build/bin/hdfnctest-shared: error while loading shared libraries: libmfhdf.so.4.2.12: cannot open shared object file: No such file or directory
```
I think you might want to undo the multiple outputs. I tried to use them with hdf5 as well after I suggested it to you, but it didn't work out at all.
