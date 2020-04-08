From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dia:_2017-06-22_=E2=86=92_2020-04-07?=
Date: Wed, 08 Apr 2020 13:58:18 +0000
Message-ID: <84555.c610976072@nixpkgs.nixlore.dev>
In-Reply-To: <84555@nixpkgs.nixlore.dev>
References: <84555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84555#issuecomment-610976072
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar
The bisect didn't go as smooth as planned. Many builds failed for various reasons and there was some bug that caused dia to crash on start. I patched couple of the bugs on the go and arrived to the following expression:
```
with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "dia";

  src = lib.cleanSource ./diagit;

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    gettext
    python3 # for install script
    gtk2 # for gtk-update-icon-cache
    #libxslt # for xsltproc
    desktop-file-utils
    intltool
  ];

  buildInputs = [
    glib
    gtk2
    libxml2
    python2
    zlib
    cairo
  ];

  postPatch = ''
    patchShebangs \
      generate_run_with_dia_env.sh \
      build-aux/post-install.py
    substituteInPlace plug-ins/wmf/wmf.cpp \
      --replace '#include "config.h"' ""
    substituteInPlace objects/standard/outline.c \
      --replace '#include "tool-icons.h"' ""
  '';

  postInstall = ''
    for dylib in "$out"/lib/dia/*.dylib; do
      ln "''${dylib}" "''${dylib%.*}.so"
    done
  '';
}
```
What I learned was that there is a "good" version of dia that is able to be built with this (or a similar) meson-based expression, which is close enough to what you propose in this PR.

**edit:** updated bisect result after fixing more irrelevant failures
```
There are only 'skip'ped commits left to test.
The first bad commit could be any of:
651f7eb4810de4f94f04a106b0a45eb0495b1381
fd5d59244fd92909896c640578a6fca940aef47f
642282d842de4e59a06c0d7b53418683352a6a65
ea21bcab9d8740cbf7feef81359525128734cea6
665f9429dc7ad9a27cc6c0c265e586f37a5db33a
c1ec976f1e450fc5cc9873b929db0bf3b96b90ae
659179878502e515b6748c3e76dd3d51422a1925
ff4c247dea72c436e0c3b206039eb7e72dd60c6c
1b7726cd9044852af07fa296e2722237ef1878ee
af3c7836c0bf9aa7ac62fbac9a3dd569a9c3db81
9927ab22db91508f594f1d31f365cd02631e6c28
d0137e84d8cb47feb873911fd49ae18ff180c9bc
33e5aaa3585f040898159bc16d1d7ca67523b0de
d0339fa23a511feb44e653655dd24b191bf6b899
5654328926b2b4872b4e6056c3bf51adf47b0fa2
5e148bac88bded7d9e21f34b2f30f24ae0c1e9eb
1bef8c839986ec6ca89a44061154c483e3a19281
We cannot bisect more!
```
