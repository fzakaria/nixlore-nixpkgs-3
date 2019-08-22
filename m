From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request sdrangel
Date: Thu, 22 Aug 2019 13:04:57 +0000
Message-ID: <67208.c523897017@nixpkgs.nixlore.dev>
In-Reply-To: <67208@nixpkgs.nixlore.dev>
References: <67208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67208#issuecomment-523897017
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just made a derivation for it, it is building and working with my limesdr
but it is also my first nix package so feel free to correct me, add libraries and hardware support
I can't get audio to work tho
```
{stdenv, fetchFromGitHub,
cmake, gnumake, gcc, pkgconfig,glew,opencv3,libusb,libopus,
boost,qt5,
fftw,fftwFloat,fftwLongDouble,fftwSinglePrec,
limesuite,
ocl-icd,
pulseAudioSupport ? true,libpulseaudio
}:
# with import <nixpkgs> {};
let
  qtlibs = [
    qt5.qtbase qt5.qtwebsockets qt5.qtmultimedia
  ];
  fftwlibs = [
    fftw fftwFloat fftwLongDouble fftwSinglePrec
  ];

  codec2 = stdenv.mkDerivation {
    name = "codec2";
    src = fetchFromGitHub {
      owner = "drowe67";
      repo = "codec2";
      rev = "567346818c0d4d697773cf66d925fdb031e15668";
      sha256 = "0ngqlh2cw5grx2lg7xj8baz6p55gfhq4caggxkb4pxlg817pwbpa";
    };
    buildInputs = [ cmake gnumake ];
  };

  cm256cc = stdenv.mkDerivation {
    name = "cm256cc";
    src = fetchFromGitHub {
      owner = "f4exb";
      repo = "cm256cc";
      rev = "f21e8bc1e9afdb0b28672743dcec111aec1d32d9";
      sha256 = "1imxg9hxh92r8ip161980axavvx1sr321lw0g8rbza59s50sd17g";
    };
    buildInputs = [ cmake gnumake boost ];
  };

  serialdv = stdenv.mkDerivation {
    name = "serialdv";
    src = fetchFromGitHub {
      owner = "f4exb";
      repo = "serialdv";
      rev = "d5830fae715f4acffa2acec33539c3a11c17a1c9";
      sha256 = "0swalyp8cbs7if6gxbcl7wf83ml8ch3k7ww4hws89rzpjvf070fr";
    };
    buildInputs = [ cmake gnumake ];
  };

  fetchedDeps = [ codec2 cm256cc serialdv ];
in
  stdenv.mkDerivation rec {
    name = "sdrangel";
    src = fetchFromGitHub {
      owner = "f4exb";
      repo = "sdrangel";
      rev = "ec22056cbf43f1150c610fd14df447cdadeadd45";
      sha256 = "05vijflnydl10l0h7ib6pwi06fmg6k740vcbkm0g5293s2z85j14";
      fetchSubmodules = false;
    };
    buildInputs = [
      cmake gcc pkgconfig glew opencv3 libusb boost libopus limesuite
    ]
    ++qtlibs
    ++fftwlibs
    ++fetchedDeps
    ++ stdenv.lib.optionals pulseAudioSupport [ libpulseaudio ]
    ;
    cmakeFlags = [
      "-DLIBSERIALDV_INCLUDE_DIR:PATH=${serialdv}/include/serialdv"
      "-DLIMESUITE_INCLUDE_DIR:PATH=${limesuite}/include"
      "-DLIMESUITE_LIBRARY:FILEPATH=${limesuite}/lib/libLimeSuite.so"
    ];

    LD_LIBRARY_PATH= "${ocl-icd}/lib";
  }
```
