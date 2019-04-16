From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy304: dead link (again)
Date: Tue, 16 Apr 2019 14:05:53 +0000
Message-ID: <59354.c483674068@nixpkgs.nixlore.dev>
In-Reply-To: <59354@nixpkgs.nixlore.dev>
References: <59354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59354#issuecomment-483674068
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pacien It looks like you are trying to build it for kernel 4.19.34 (Most probably the default one for 19.03)
It seams, the driver is marked as broken for kernels >= 4.18 for a reason
```
    broken = stdenv.lib.versionAtLeast kernel.version "4.18";
```
This steams still to apply even with the `-7` version of the patch, though there is something about improving kernel compatibility in the [changelog](https://metadata.ftp-master.debian.org/changelogs//non-free/n/nvidia-graphics-drivers-legacy-304xx/nvidia-graphics-drivers-legacy-304xx_304.137-7_changelog)

I have also found this bug report https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=925340 for Linux 5.0 kernel compatibility so we might be out of luck here.

Edit: 
For reference: https://github.com/NixOS/nixpkgs/issues/37768 https://github.com/NixOS/nixpkgs/pull/37866
