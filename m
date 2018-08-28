From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv: Deprecate `stdenv.system`
Date: Tue, 28 Aug 2018 20:26:03 +0000
Message-ID: <45717.patch.8c9b50d20782@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717/commits/8c9b50d20782ad75c7b8e42a40420c858ddec4ca
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - `stdenv.hostPlatform.system` is more explicit. Even if you don't care
 about cross, making clear the intent is good for us cross maintainers
 who might want to make your package work cross-buildable.

 - `system`, wherever it is bound, is rarely the ideal tool for the job.
 Usually it either is too fine-grained or coarse-grained. If one just
 cares about CPU arch or OS, it is bad to inspect both at once with
 `system` because the code will break if a new arch or OS is added. If
 one cares about everything, say for prebuilt binaries, `system` doesn't
 include the ABI, which could lead to broken binaries, or the inability
 to provide both.
---
 pkgs/stdenv/generic/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index be9d38f9780a..19654a77983d 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -127,8 +127,9 @@ let
         "`stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead"
         hostPlatform.isAarch32;
 
-      # The derivation's `system` is `buildPlatform.system`.
-      inherit (buildPlatform) system;
+      system = builtins.trace
+        ("`stdenv.system` is deprecated since 18.09. Please use `stdenv.hostPlatform.system`.")
+        hostPlatform.system;
 
       # Whether we should run paxctl to pax-mark binaries.
       needsPax = isLinux;
