From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Sun, 24 Sep 2017 20:44:44 +0000
Message-ID: <29392.c331739007@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-331739007
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed some more fixes for the sandboxed build. Apparently, `nix-build --option build-use-sandbox true` does not do anything on NixOS.

Regarding the g-ir-scanner: With non-meson builds, libtool was used and it defined `libdir` field inside libpolari-1.0.la. g-ir-scanner then read the field and used the path inside the gir file. Meson does not use libtool leaving gi without the knowledge of the install path. Gi will try to find the library but since it is not yet installed during buildPhase, it will fail and use $lib/lib as a fallback from our patch.
