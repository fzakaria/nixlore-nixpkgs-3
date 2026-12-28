From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] twolame: enable structuredAttrs
Date: Mon, 28 Dec 2026 23:05:41 +0000
Message-ID: <608708.patch.d86da641a989@nixpkgs.nixlore.dev>
In-Reply-To: <608708@nixpkgs.nixlore.dev>
References: <608708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608708/commits/d86da641a9897de4417c540c60a4a40ce15795e6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twolame/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tw/twolame/package.nix b/pkgs/by-name/tw/twolame/package.nix
index 65ee9c7753c5..39edfb1d41f3 100644
--- a/pkgs/by-name/tw/twolame/package.nix
+++ b/pkgs/by-name/tw/twolame/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation {
 
   doCheck = false; # fails with "../build-scripts/test-driver: line 107: -Mstrict: command not found"
 
+  __structuredAttrs = true;
+
   meta = {
     description = "MP2 encoder";
     mainProgram = "twolame";
