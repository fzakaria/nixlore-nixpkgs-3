From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] haskell-threads: disable test suite to avoid intermittent failures
Date: Sun, 08 Feb 2015 19:21:35 +0000
Message-ID: <6237.patch.bae95790ffc5@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/bae95790ffc5782b644ac810e369eb33dc0716b8
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c273db7884b4..5d2176e0bd25 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -435,6 +435,9 @@ self: super: {
   # https://github.com/d12frosted/CanonicalPath/issues/3
   system-canonicalpath = dontCheck super.system-canonicalpath;
 
+  # https://github.com/basvandijk/threads/issues/10
+  threads = dontCheck super.threads;
+
 } // {
 
   # Not on Hackage.
