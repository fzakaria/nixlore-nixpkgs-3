From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghq: 0.8.0 -> 0.10.2
Date: Tue, 30 Apr 2019 14:19:05 +0000
Message-ID: <60391.c487970654@nixpkgs.nixlore.dev>
In-Reply-To: <60391@nixpkgs.nixlore.dev>
References: <60391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60391#issuecomment-487970654
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macOS 10.14.4, when I tried to build ghq 0.10.2 with the command:

```sh
$ nix-build -A ghq --option sandbox true
```

I got this error:

```
unpacking source archive /nix/store/0dc9h8wq2njmlqmbpnfinddndkz7vbci-go1.12.1.src.tar.gz
dyld: Library not loaded: @rpath/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: /nix/store/k8vwg7kzd4f0nwnpmjy3i1zbjqivaz69-gnutar-1.32/bin/tar
  Reason: no suitable image found.  Did find:
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
/nix/store/bv4w6nsaab0x1j47ilb34figw9sg92dm-stdenv-darwin/setup: line 842: 16880 Abort trap: 6           tar xf "$fn"
do not know how to unpack source archive /nix/store/0dc9h8wq2njmlqmbpnfinddndkz7vbci-go1.12.1.src.tar.gz
builder for '/nix/store/y5f3zf9ixf1kmxsyl54r5rh4hj0n3jg2-go-1.12.1.drv' failed with exit code 1
cannot build derivation '/nix/store/28lgz6gx7947r3gnx3sa561hwyziql4r-ghq-0.10.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/28lgz6gx7947r3gnx3sa561hwyziql4r-ghq-0.10.2.drv' failed
```

The same error is occured by building go in sandbox.

```sh
$ nix-env --install go --option sandbox true
installing 'go-1.12.1'
these derivations will be built:
  /nix/store/y5f3zf9ixf1kmxsyl54r5rh4hj0n3jg2-go-1.12.1.drv
building '/nix/store/y5f3zf9ixf1kmxsyl54r5rh4hj0n3jg2-go-1.12.1.drv'...
unpacking sources
unpacking source archive /nix/store/0dc9h8wq2njmlqmbpnfinddndkz7vbci-go1.12.1.src.tar.gz
dyld: Library not loaded: @rpath/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: /nix/store/k8vwg7kzd4f0nwnpmjy3i1zbjqivaz69-gnutar-1.32/bin/tar
  Reason: no suitable image found.  Did find:
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
/nix/store/bv4w6nsaab0x1j47ilb34figw9sg92dm-stdenv-darwin/setup: line 842: 25489 Abort trap: 6           tar xf "$fn"
do not know how to unpack source archive /nix/store/0dc9h8wq2njmlqmbpnfinddndkz7vbci-go1.12.1.src.tar.gz
builder for '/nix/store/y5f3zf9ixf1kmxsyl54r5rh4hj0n3jg2-go-1.12.1.drv' failed with exit code 1
error: build of '/nix/store/y5f3zf9ixf1kmxsyl54r5rh4hj0n3jg2-go-1.12.1.drv' failed
```

So it seems the error is not specific for ghq. This might not be a problem?

Building ghq succeeds without sandbox.

Added:

`nix-review` causes the same error.
