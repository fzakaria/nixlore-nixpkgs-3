From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MinGW-W64 cross-compilation bug roundup
Date: Tue, 18 Apr 2017 14:40:58 +0000
Message-ID: <24984.c294866345@nixpkgs.nixlore.dev>
In-Reply-To: <24984@nixpkgs.nixlore.dev>
References: <24984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24984#issuecomment-294866345
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] Get `std::future` working.

The last time I checked, the C++ `std::future` class was not working in the mingw-w64 toolchain from nixpkgs.  There was a compile-time error due to the class being disabled.  I think you need to build winpthreads and install it at the same as the mingw-crt, and then use `--enable-threads=posix` when building the final GCC toolchain.  Then GCC's libstdc++ will use winpthreads to implement `std::future` and things like that.  I got it working in [nixcrpkgs](https://github.com/DavidEGrayson/nixcrpkgs) if you want to take a look.
