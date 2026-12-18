From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.ImageScale: move env variable into env
Date: Fri, 18 Dec 2026 01:42:00 +0000
Message-ID: <604023.patch.732b8720ae82@nixpkgs.nixlore.dev>
In-Reply-To: <604023@nixpkgs.nixlore.dev>
References: <604023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604023/commits/732b8720ae82d4035ef9965307fac8a5bd611cb5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv exports this anyway, but morally it belongs in env.
---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 87880f6f8a72..e08541fba5ed 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17656,7 +17656,7 @@ with self;
     propagatedBuildInputs = [ pkgs.zlib ];
     # -ffast-math makes GCC emit libmvec calls (e.g. _ZGVbN2v_cos), so link libm
     # explicitly to pull in libmvec through glibc's AS_NEEDED linker script.
-    NIX_LDFLAGS = "-lm";
+    env.NIX_LDFLAGS = "-lm";
     makeMakerFlags = [
       "--with-jpeg-includes=${pkgs.libjpeg.dev}/include"
       "--with-jpeg-libs=${pkgs.libjpeg.out}/lib"
