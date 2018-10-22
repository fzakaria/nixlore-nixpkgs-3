From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: disable zstd
Date: Mon, 22 Oct 2018 21:14:39 +0000
Message-ID: <48833.c431989386@nixpkgs.nixlore.dev>
In-Reply-To: <48833@nixpkgs.nixlore.dev>
References: <48833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48833#issuecomment-431989386
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seems one has to patch/configure arrow-cpp to not download zstd itself:

```
[  1%] Performing download step (download, verify and extract) for 'zstd_ep'
CMake Error at zstd_ep-stamp/zstd_ep-download-RELEASE.cmake:16 (message):
  Command failed: 1
   '/nix/store/sxxy01wn82n7wjl5a384344m2i4xszx6-cmake-3.12.1/bin/cmake' '-Dmake=' '-Dconfig=' '-P' '/build/apache-arrow-0.11.0/cpp/build/zstd_ep-prefix/src/zstd_ep-stamp/zstd_ep-download-RELEASE-impl.cmake'
  See also
    /build/apache-arrow-0.11.0/cpp/build/zstd_ep-prefix/src/zstd_ep-stamp/zstd_ep-download-*.log
```
