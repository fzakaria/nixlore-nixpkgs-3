From: "Manuel Mendez" <mmendez534@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] netperf: enable-demo mode
Date: Wed, 09 May 2018 04:39:23 +0000
Message-ID: <40202.patch.1667d6b0a82f@nixpkgs.nixlore.dev>
In-Reply-To: <40202@nixpkgs.nixlore.dev>
References: <40202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40202/commits/1667d6b0a82f14ef40709e7b52b764932c581a56
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/netperf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/netperf/default.nix b/pkgs/applications/networking/netperf/default.nix
index 0f943050b254..71a72b890c1f 100644
--- a/pkgs/applications/networking/netperf/default.nix
+++ b/pkgs/applications/networking/netperf/default.nix
@@ -15,6 +15,7 @@ stdenv.mkDerivation rec {
   autoreconfPhase = ''
     autoreconf -i -I src/missing/m4
   '';
+  configureFlags = [ "--enable-demo" ];
   enableParallelBuilding = true;
 
   meta = {
