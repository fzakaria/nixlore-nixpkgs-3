From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to package gaminganywhere
Date: Sun, 24 Feb 2019 14:01:00 +0000
Message-ID: <56273.c466779819@nixpkgs.nixlore.dev>
In-Reply-To: <56273@nixpkgs.nixlore.dev>
References: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273#issuecomment-466779819
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I read yesterday the pills and looked over it again, rewrite it a bit more general:

But then I fall back to the beginning:
```
with (import <nixpkgs> {});
derivation {
  name = "ge-0.8.0";
  builder = "${bash}/bin/bash";
  args = [ ./ga-builder.sh ];
  buildInputs = [ gnutar gzip gnumake gcc binutils-unwrapped coreutils gawk gnused gnugrep pkgconfig];
  src = ./v0.8.0.tar.gz;
  system = builtins.currentSystem;
}
```
In what package is the libswscale stuff in nixos there seems no seperate package for it?
`
Package libswscale was not found in the pkg-config search path.`
