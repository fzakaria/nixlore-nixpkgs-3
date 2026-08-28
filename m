From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 92/92] make-derivation: avoid removeAttrs if raw outputChecks are empty
Date: Fri, 28 Aug 2026 20:55:58 +0000
Message-ID: <557507.patch.8ce7201e8efb@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/8ce7201e8efb1974863a55169725f86928c26f07
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index a107492eb444..e1d2225199b1 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -863,7 +863,7 @@ let
                     # the debug output which could carry references, but
                     # that's "normal". Notably it symlinks to the source.
                     # So disable reference checking for the debug output
-                    if separateDebugInfo' && name == "debug" then
+                    if raw != { } && separateDebugInfo' && name == "debug" then
                       removeAttrs raw referenceCheckingAttrsToRemove
                     else
                       raw;
