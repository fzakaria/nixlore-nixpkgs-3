From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] clwrapper: build-with-lisp.sh: asdf/image package is now uiop/image
Date: Sat, 24 Sep 2016 00:37:00 +0000
Message-ID: <18907.patch.dc260ab49da4@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/dc260ab49da4b16e05b76d0de346eef09fa0d71c
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/clwrapper/build-with-lisp.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/lisp-modules/clwrapper/build-with-lisp.sh b/pkgs/development/lisp-modules/clwrapper/build-with-lisp.sh
index 030e9e403237..13965f14c5e2 100755
--- a/pkgs/development/lisp-modules/clwrapper/build-with-lisp.sh
+++ b/pkgs/development/lisp-modules/clwrapper/build-with-lisp.sh
@@ -47,7 +47,7 @@ case "$NIX_LISP" in
                   :toplevel (lambda ()
                     (setf common-lisp:*standard-input* (sb-sys::make-fd-stream 0 :input t :buffering :line))
                     (setf common-lisp:*standard-output* (sb-sys::make-fd-stream 1 :output t :buffering :line))
-                    (setf asdf/image:*command-line-arguments* (cdr sb-ext:*posix-argv*))
+                    (setf uiop/image:*command-line-arguments* (cdr sb-ext:*posix-argv*))
                     $code)
                     :executable t :save-runtime-options t :purify t))"
                 systems=":sb-posix $systems"
