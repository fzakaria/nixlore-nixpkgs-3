From: =?utf-8?b?Q2xhZXMgV2FsbGluICjpn4vlmInoqqAp?= <claes.wallin@greatsinodevelopment.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] racket-minimal: add description
Date: Sat, 10 Feb 2018 05:35:18 +0000
Message-ID: <34801.patch.ebf394be85b4@nixpkgs.nixlore.dev>
In-Reply-To: <34801@nixpkgs.nixlore.dev>
References: <34801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34801/commits/ebf394be85b4cd34f68c9906c50e45e21ef88db7
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/racket/minimal.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
index d83bb9f194e7..900ee9f07e3e 100644
--- a/pkgs/development/interpreters/racket/minimal.nix
+++ b/pkgs/development/interpreters/racket/minimal.nix
@@ -7,4 +7,11 @@ racket.overrideAttrs (oldAttrs: rec {
     inherit name;
     sha256 = "0c565jy2y3gjl5lncd5adjsrj8c24p4i062kphv26ni5q1nn5ip5";
   };
+
+  description = "Racket without bundled packages, such as Mr Racket.";
+  longDescription = ''The essential package racket-libs is included,
+    as well as libraries that live in collections. In particular, raco
+    and the pkg library are still bundled.
+  '';
+
 })
