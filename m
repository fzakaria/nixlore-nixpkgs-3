From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] twolame: enable structuredAttrs
Date: Thu, 31 Dec 2026 11:25:27 +0000
Message-ID: <609787.patch.d86da641a989@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/d86da641a9897de4417c540c60a4a40ce15795e6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112527.RncB1161eGgUTLVlNbc-hSGhyOOSsAv9euH8TtPM5uU@z>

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
