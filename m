From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override glibc with a patch for a specific package?
Date: Tue, 13 Nov 2018 23:39:55 +0000
Message-ID: <50329.c438480709@nixpkgs.nixlore.dev>
In-Reply-To: <50329@nixpkgs.nixlore.dev>
References: <50329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50329#issuecomment-438480709
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you don't need stdenvOverrides, actually. I think something like this should work:

```
self: super: {
  libc = super.glibc.override {
    inherit (super) stdenv;
  };
  linuxHeaders = (super.callPackage "${super.path}/pkgs/os-specific/linux/kernel-headers" {
    inherit (super) stdenv;
  }).linuxHeaders;

  stdenv = if super.stdenv.isLinux && super.stdenv.cc != null && super.stdenv.cc ? override then super.stdenv.override {
    cc = super.stdenv.cc.override {
      inherit (self) libc;
      bintools = if super.stdenv.cc.bintools ? override then
        (super.stdenv.cc.bintools.override {
          inherit (self) libc;
        }) else super.stdenv.cc.bintools;
    };
  } else super.stdenv;
}
```
