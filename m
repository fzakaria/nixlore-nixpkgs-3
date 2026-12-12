From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.time-machine: skip more tests on 32-bit
Date: Sat, 12 Dec 2026 15:19:56 +0000
Message-ID: <601400.patch.f63560073f9b@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/f63560073f9b2e2bad79b1cf46091f6190ad62c7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151956.YsI2tmGqlACctG15hjaIyFrKPQC_aGHSAMuAfbFUZBk@z>

---
 pkgs/development/python-modules/time-machine/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/time-machine/default.nix b/pkgs/development/python-modules/time-machine/default.nix
index 9e9ab369187e..ab091a5a50b6 100644
--- a/pkgs/development/python-modules/time-machine/default.nix
+++ b/pkgs/development/python-modules/time-machine/default.nix
@@ -67,6 +67,7 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.is32bit [
     # FIXME(time32)
     "distant_destination"
+    "far_future"
     "test_fuzz"
   ];
 
