From: "Maciek Starzyk" <mstarzyk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tab: cleanup
Date: Mon, 02 Sep 2019 20:33:57 +0000
Message-ID: <67965.patch.37d038eb2589@nixpkgs.nixlore.dev>
In-Reply-To: <67965@nixpkgs.nixlore.dev>
References: <67965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67965/commits/37d038eb2589935a50246cec124206b608c0f418
X-GitHub-Login: mstarzyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/tab/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/text/tab/default.nix b/pkgs/tools/text/tab/default.nix
index 1c7dd598ce73..1ec3bf9259b8 100644
--- a/pkgs/tools/text/tab/default.nix
+++ b/pkgs/tools/text/tab/default.nix
@@ -3,24 +3,27 @@
 stdenv.mkDerivation rec {
   version = "7.1";
   pname = "tab";
-  name = "${pname}-${version}";
 
   src = fetchFromBitbucket {
     owner = "tkatchev";
-    repo = "${pname}";
-    rev = "${version}";
+    repo = pname;
+    rev = version;
     sha256 = "049wx24b4v8alhvc05z7snyzaf6fk9w2npc4kklp366yjl1l4qbb";
   };
 
-  buildInputs = [ python2 ];
+  nativeBuildInputs = [ python2 ];
 
   doCheck = true;
 
-  checkPhase = ''make test'';
+  checkTarget = "test";
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp tab $out/bin
+
+    runHook postInstall
   '';
 
   meta = with stdenv.lib; {
