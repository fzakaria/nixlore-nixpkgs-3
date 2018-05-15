From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] thin-provisioning-tools: fix build w/musl re:PAGE_SIZE
Date: Tue, 15 May 2018 17:05:32 +0000
Message-ID: <40559.patch.42e4f90afb64@nixpkgs.nixlore.dev>
In-Reply-To: <40559@nixpkgs.nixlore.dev>
References: <40559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40559/commits/42e4f90afb6476faf5245e175a0d68bd383e4ac6
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/thin-provisioning-tools/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/thin-provisioning-tools/default.nix b/pkgs/tools/misc/thin-provisioning-tools/default.nix
index 26fca485fec2..64b059bbfea0 100644
--- a/pkgs/tools/misc/thin-provisioning-tools/default.nix
+++ b/pkgs/tools/misc/thin-provisioning-tools/default.nix
@@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ expat libaio boost ];
 
+  postPatch = stdenv.lib.optional stdenv.hostPlatform.isMusl ''
+    sed -i -e '/PAGE_SIZE/d' -e '1i#include <limits.h>' \
+      block-cache/io_engine.h unit-tests/io_engine_t.cc
+  '';
+
   meta = with stdenv.lib; {
     homepage = https://github.com/jthornber/thin-provisioning-tools/;
     description = "A suite of tools for manipulating the metadata of the dm-thin device-mapper target";
