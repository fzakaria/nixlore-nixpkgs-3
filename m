From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.libusb1: Fix darwin build
Date: Sun, 09 Sep 2018 19:59:14 +0000
Message-ID: <46440.c419740888@nixpkgs.nixlore.dev>
In-Reply-To: <46440@nixpkgs.nixlore.dev>
References: <46440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46440#issuecomment-419740888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46440&attempt_id=c80bb648-5db1-4677-b9b3-88a0a41e29e9)

Attempted: python27Packages.libusb1, python36Packages.libusb1

Partial log (click to expand)
```
...../private/tmp/nix-build-python3.6-libusb1-1.6.6.drv-0/libusb1-1.6.6/usb1/__init__.py:2129: DeprecationWarning: Use "with USBContext() as context:" for safer cleanup on interpreter shutdown. See also USBContext.open().
  DeprecationWarning,
....../private/tmp/nix-build-python3.6-libusb1-1.6.6.drv-0/libusb1-1.6.6/usb1/__init__.py:973: DeprecationWarning: USBPollerThread causes long stalls when used with poll (it was intended for epoll), and is generally misleading. Consider calling looping over context.handleEvents() in a thread instead.
  DeprecationWarning,
...
----------------------------------------------------------------------
Ran 14 tests in 0.425s

OK
error: build of '/nix/store/zdh43dgvqbw15adl40nhr0a69z5r8ypy-python2.7-libusb1-1.6.6.drv' failed
```
