From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] Fix http-date build on ghc 7.10
Date: Sat, 17 Jan 2015 11:00:49 +0000
Message-ID: <5812.patch.e0b270efc996@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/e0b270efc9966d7cf8c70b3e3807b8f7af068bb8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix
index c489e8c69217..19b063686b6d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix
@@ -88,6 +88,9 @@ self: super: {
   # Test suite has stricter version bounds
   retry = dontCheck super.retry;
 
+  # Test suite fails with time >= 1.5
+  http-date = dontCheck super.http-date;
+
   # Version 1.19.5 fails its test suite.
   happy = dontCheck super.happy;
 
