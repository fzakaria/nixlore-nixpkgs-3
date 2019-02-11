From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocaml-4.08:_disable_=E2=80=9Cstrictoverflow?= =?utf-8?q?=E2=80=9D_hardening?=
Date: Mon, 11 Feb 2019 16:27:00 +0000
Message-ID: <55570.patch.b9b00c3f3515@nixpkgs.nixlore.dev>
In-Reply-To: <55570@nixpkgs.nixlore.dev>
References: <55570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55570/commits/b9b00c3f3515a5cfd19732acdf7003b66f8910bf
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/4.08.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/ocaml/4.08.nix b/pkgs/development/compilers/ocaml/4.08.nix
index 3365c47c0d6d..c6d0a114974f 100644
--- a/pkgs/development/compilers/ocaml/4.08.nix
+++ b/pkgs/development/compilers/ocaml/4.08.nix
@@ -6,4 +6,7 @@ import ./generic.nix {
 
   # If the executable is stripped it does not work
   dontStrip = true;
+
+  # Breaks build with Clang
+  hardeningDisable = [ "strictoverflow" ];
 }
