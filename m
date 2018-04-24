From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maxima-ecl: Disable more failing tests
Date: Tue, 24 Apr 2018 11:40:48 +0000
Message-ID: <39403.patch.396b5d9c6552@nixpkgs.nixlore.dev>
In-Reply-To: <39403@nixpkgs.nixlore.dev>
References: <39403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39403/commits/396b5d9c655247c776e7dc6789ad623502c1cc4b
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/maxima/known-ecl-failures.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/maxima/known-ecl-failures.patch b/pkgs/applications/science/math/maxima/known-ecl-failures.patch
index c32912b316e2..f1d612d993e6 100644
--- a/pkgs/applications/science/math/maxima/known-ecl-failures.patch
+++ b/pkgs/applications/science/math/maxima/known-ecl-failures.patch
@@ -7,7 +7,7 @@ index 45a81f4..36c35b8 100644
          ((mlist) "rtest11" #+(or gcl cmucl ccl64) 158 #+(or gcl cmucl ccl64) 174 #+gcl 175)
          "rtest13" "rtest13s"
 -        "rtest14"
-+        ((mlist simp) "rtest14" 250 307 310 312 319) ;; fails with ecl
++        ;; "rtest14" ;; some tests sometimes fail with ecl, hard to reproduce. Observed failing: 250, 267, 297, 307, 310, 312, 315, 319
          "rtest15"
  	;; ccl versions 1.11 and earlier fail test 50.  Mark it as a
  	;; known failure.  Presumably 1.12 will have this fixed.
