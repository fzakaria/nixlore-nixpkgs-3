From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: restore OpenCL support.
Date: Tue, 17 Mar 2020 18:39:24 +0000
Message-ID: <82729.c600234320@nixpkgs.nixlore.dev>
In-Reply-To: <82729@nixpkgs.nixlore.dev>
References: <82729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82729#issuecomment-600234320
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that means that all the infrastructure works.  The OpenCL ICD loader can find the Mesa ICD and talk to the hardware.  It just can't compile any kernels, because some GPU-specific library files are missing.

[Here](https://gist.github.com/athas/8a169f818eb768d8d5a588d4a4f1eaf4) is a small OpenCL test program that compiles and launches a kernel.  Compile with

```
$ nix-shell -p ocl-icd -p opencl-headers --run 'gcc rot13.c -o rot13 -lOpenCL'
```

and then run with

```
$ ./rot13
```

I don't expect it'll work on your machine.  It also doesn't work on my Vega 64, as the kernel launch hangs forever.  That's an improvement, though: Mesa OpenCL used to reboot my computer, even on non-NixOS distributions.

The general buggyness of Mesa OpenCL is going to be an obstacle to testing this...
