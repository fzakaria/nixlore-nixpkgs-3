From: "epipping" <epipping@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Hdf5
Date: Sat, 11 Jun 2016 21:37:37 +0000
Message-ID: <14622.c225395899@nixpkgs.nixlore.dev>
In-Reply-To: <14622@nixpkgs.nixlore.dev>
References: <14622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14622#issuecomment-225395899
X-GitHub-Login: epipping
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dguibert This slightly cryptic matter is down to the use of `NAMES`. The [README](ftp://www.hdfgroup.org/HDF5/current/src/unpacked/release_docs/USING_HDF5_CMake.txt) on how to use HDF5 with cmake says that you should use the cmake check

```
find_package(HDF5 NAMES hdf5 COMPONENTS C static)
```

The keyword `NAMES` in conjunction with `hdf5` here means that `FindHDF5.cmake` (installed by cmake) is ignored and `hdf5-config.cmake` is used instead. The latter is installed by hdf5 if you use the cmake build system.

So you have the choice between using

```
find_package(HDF5 NAMES hdf5)
```

and

```
find_package(HDF5)
```

The former will always work and just use the cmake-provided configuration. The latter will only work if hdf5 was built via cmake. Does the latter provide any advantage over the former? Not that I'm aware of. So why does `hdf5-config.cmake` even exist? I don't know.
