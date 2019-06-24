From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Mon, 24 Jun 2019 00:05:20 +0000
Message-ID: <63708.c504800033@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-504800033
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having a NixOS profile or module to do this would be very useful! it would be interesting to see how close to Clear Linux performance we can get.

/cc @volth

I don't think it's a good idea to make this the default, however. There is always a good reason these things are not made the default for GCC, Linux, and other software. For instance, Clear Linux only supports Westmere and later Intel CPUs, as well as disabling. Based on the Phoronix article (https://www.phoronix.com/scan.php?page=article&item=ubuntu-clear-tweaks&num=1) and https://github.com/InBetweenNames/gentooLTO, here are some of the flags that could be useful:

## GCC
arch: westmere
tune: haswell
configure flags:

```
--enable-offload-targets=nvptx-none
--disable-libunwind-exceptions
--enable-lto
```

(possible) C flags:

```
-O3
-feliminate-unused-debug-types
--param=ssp-buffer-size=32
-Wl--copy-dt-needed-entries-m64-fasynchronous-unwind-tables
-fasynchronous-unwind-tables
-fno-semantic-interposition
-ffat-lto-objects
-fno-signed-zeros
-fno-trapping-math
-fassociative-math
-fexceptions
-ftree-loop-distribute-patterns
-Wl,-sort-common
-fno-semantic-interposition
-fipa-pta
-fdevirtualize-at-ltrans
```

## Glibc

```--enable-tunables=...```

## Linux

patches: https://github.com/clearlinux-pkgs/linux

## Systemd

patches: https://github.com/clearlinux-pkgs/systemd
