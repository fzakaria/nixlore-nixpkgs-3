From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python3Packages.willow: unpin flit-core
Date: Sat, 12 Dec 2026 15:19:18 +0000
Message-ID: <601400.patch.a9cdf45b9355@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/a9cdf45b9355b86f8d4e476cb938126cbf2076c8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151918.Qtxm0hWTYvURcmBJLEFwbgVAWbbdalKKuXQPQ5aqHx0@z>

---
 pkgs/development/python-modules/willow/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/willow/default.nix b/pkgs/development/python-modules/willow/default.nix
index 987eaad438dc..80781e412ed7 100644
--- a/pkgs/development/python-modules/willow/default.nix
+++ b/pkgs/development/python-modules/willow/default.nix
@@ -24,6 +24,11 @@ buildPythonPackage rec {
     hash = "sha256-vboQwOEDRdbwmLT2EW1iF98ZuyzEzlrP2k2ZcvVKjFE=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'flit_core >=3.2,<4' flit_core
+  '';
+
   build-system = [ flit-core ];
 
   dependencies = [
