From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux kernel doesn't cross compile
Date: Thu, 22 Nov 2018 12:52:15 +0000
Message-ID: <50915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50915
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hello.

I have the following while trying to cross compile the kernel:

```
  1 output '/nix/store/kp2rz218fbcdacwbkxyix2lzgd1fmdga-linux-4.19.2-armv7l-unknown-linux-gnueabihf-dev' is not allowed to refer to the following paths:
  2    /nix/store/08nciki42z9yxxxk1xrx02kdhrf9ap4h-perl-5.28.0
  3    /nix/store/7hrnv8ns7bwa4dvh802nk8k8qpdmzaai-openssl-1.0.2p-dev
  4    /nix/store/ngfsds0ad30ajgzzg0fndkp05hn4awha-gcc-wrapper-7.3.0
  5 cannot build derivation '/nix/store/sd7d84sxh99bymcgd5nj0dwi5cv685fp-nixos-system-nixos-19.03.git.ff0acea-armv7l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
```

I see the below in generic.nix
```
  90 
  91     depsBuildBuild = [ buildPackages.stdenv.cc ];
  92     nativeBuildInputs = [ perl ]
  93       ++ lib.optionals (stdenv.lib.versionAtLeast version "4.16") [ bison flex ];
  94 
```

More leakage. Any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50915
