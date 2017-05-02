From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilers should be supported better/more available
Date: Tue, 02 May 2017 22:52:39 +0000
Message-ID: <24899.c298783559@nixpkgs.nixlore.dev>
In-Reply-To: <24899@nixpkgs.nixlore.dev>
References: <24899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24899#issuecomment-298783559
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, turns out cross-compilers (C ones, at least) are pretty easy to make by doing something like this:
```
let
  pkgs = import <nixpkgs> {
    config = {
      packageOverrides = super: {
        gcc = super.gcc6;
      };
    };
    crossSystem = rec {
      config = "powerpc64-linux-gnu";
      bigEndian = true;
      arch = "powerpc64";
      float = "hard";
      withTLS = true;
      libc = "glibc";
      platform = {
        kernelMajor = "2.6";
        kernelArch = "powerpc";
        kernelHeadersBaseConfig = "pseries_defconfig";
        kernelBaseConfig = "pseries_defconfig";
        gcc = {
          cpu_64 = "power8";
          cpu_32 = "power8";
        };
      };
      openssl.system = "linux-generic32";
      inherit (platform) gcc;
    };
  };
in pkgs.stdenv.mkDerivation {
  name = "shell";
}
```
This could at least be documented better.
