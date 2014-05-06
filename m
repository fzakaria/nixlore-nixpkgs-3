From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: update to 0.1.81
Date: Tue, 06 May 2014 22:03:16 +0000
Message-ID: <2548.c42365749@nixpkgs.nixlore.dev>
In-Reply-To: <2548@nixpkgs.nixlore.dev>
References: <2548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2548#issuecomment-42365749
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's trying to do a download during the build:

```
[  5%] Performing download step (download, verify and extract) for 'zlib'
-- downloading...
     src='http://download.draios.com/dependencies/zlib-1.2.8.tar.gz'
     dst='/tmp/nix/nix-build-sysdig-0.1.81.drv-0/sysdig-0.1.81/build/zlib-prefix/src/zlib-1.2.8.tar.gz'
     timeout='none'
CMake Error at zlib-stamp/download-zlib.cmake:9 (file):
  file DOWNLOAD HASH mismatch

    for file: [/tmp/nix/nix-build-sysdig-0.1.81.drv-0/sysdig-0.1.81/build/zlib-prefix/src/zlib-1.2.8.tar.gz]
      expected hash: [44d667c142d7cda120332623eab69f40]
        actual hash: [d41d8cd98f00b204e9800998ecf8427e]



make[2]: *** [zlib-prefix/src/zlib-stamp/zlib-download] Error 1
make[1]: *** [CMakeFiles/zlib.dir/all] Error 2
make: *** [all] Error 2
```
