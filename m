From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] haskell: add test tool for conduit-extra
Date: Fri, 13 Jul 2018 21:44:04 +0000
Message-ID: <43498.patch.1a5876038067@nixpkgs.nixlore.dev>
In-Reply-To: <43498@nixpkgs.nixlore.dev>
References: <43498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43498/commits/1a5876038067a59378ac87b754f81a39db1a9169
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hspec-discover is needed
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ac84d915a20e..867924b6619e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1126,4 +1126,5 @@ self: super: {
   http-types = addTestToolDepend super.http-types self.hspec-discover;
   invariant = addTestToolDepend super.invariant self.hspec-discover;
   hpack = addTestToolDepend super.hpack self.hspec-discover;
+  conduit-extra = addTestToolDepend super.conduit-extra self.hspec-discover;
 }
