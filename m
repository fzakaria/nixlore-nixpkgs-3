From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU radio 3.8 update meta issue
Date: Sat, 28 Mar 2020 10:00:54 +0000
Message-ID: <82263.c605422290@nixpkgs.nixlore.dev>
In-Reply-To: <82263@nixpkgs.nixlore.dev>
References: <82263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82263#issuecomment-605422290
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Please tell me @markuskowa what do you think about the following arrangement of files attributes:


Files in `pkgs/applications/radio/gnuradio/` will look like this:

```
pkgs/applications/radio/gnuradio
├── 3.7
│   ├── default.nix
│   └── unwrapped.nix
├── 3.8
│   ├── default.nix
│   └── unwrapped.nix
├── plugins
│   ├── ais.nix
│   ├── default.nix
│   ├── gsm.nix
│   ├── limesdr.nix
│   ├── nacl.nix
│   ├── osmosdr.nix
│   └── rds.nix
└── wrapper.nix
```

While in `all-packages`, we'll have:

```
  gnuradio_3_7 = recurseIntoAttrs(callPackage ../applications/radio/gnuradio/3.7 { });
  gnuradio_3_8 = recurseIntoAttrs(callPackage ../applications/radio/gnuradio/3.8 { });
```

And every plugin derivation will be called with a specific gnuradio package which'll get compiled with it. A user would be able to access every gnuradio plugin via e.g `gnuradio_3_7.limesdr` or `gnuradio_3_8.limesdr`. I'll outline what behaviour a user would get for gr-* packages per version status:

#### `gr-foo` has a new version compatible with both gnuradio versions

You'd be able to simply access `gnuradio_3_8.foo` and `gnuradio_3_7.foo` while each was compiled with the relevant gnuradio version.

#### `gr-bar` has a new version compatible only with 3.8 while the previous version works with 3.7 only

You'd be able to access both `gnuradio_3_8.bar` and `gnuradio_3_7.bar` while `gnuradio_3_7.bar` will use the latest version of `gr-bar` that supported gnuradio 3.7.

#### `gr-bla` hasn't had an update compatible 3.8

You'd be able to access only `gnuradio_3_7.bla` and trying to access `gnuradio_3_8.bla` will spit an error such as:

```
gr-bla is compatible only with gnuradio 3.7, please use gnuradio_3_7.bla
```
