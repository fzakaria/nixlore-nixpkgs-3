From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] speech-tools: run tests
Date: Thu, 15 Mar 2018 05:04:48 +0000
Message-ID: <37068.patch.e6ff717b569a@nixpkgs.nixlore.dev>
In-Reply-To: <37068@nixpkgs.nixlore.dev>
References: <37068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37068/commits/e6ff717b569a4690e8088c86d975aee558e35c6a
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/speech-tools/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/speech-tools/default.nix b/pkgs/development/libraries/speech-tools/default.nix
index 8e5ee80b0bf2..22d66b7e71d1 100644
--- a/pkgs/development/libraries/speech-tools/default.nix
+++ b/pkgs/development/libraries/speech-tools/default.nix
@@ -30,6 +30,10 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  doCheck = true;
+
+  checkTarget = "test";
+
   meta = with stdenv.lib; {
     description = "Text-to-speech engine";
     maintainers = with maintainers; [ raskin ];
