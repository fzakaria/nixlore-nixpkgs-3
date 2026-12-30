From: "Alessio Caiazza" <code.git@caiazza.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgnord: 0.2.2 -> 0.2.2-unstable-2026-11-01
Date: Wed, 30 Dec 2026 08:50:41 +0000
Message-ID: <609338.patch.55da1dd59df1@nixpkgs.nixlore.dev>
In-Reply-To: <609338@nixpkgs.nixlore.dev>
References: <609338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609338/commits/55da1dd59df1d7d5b3b4ecf4328650fea3fb44e6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wgnord 0.2.2 identifies itself as NordApp 3.18.5. NordVPN's
credentials API now returns the literal string "DEPRECATED" as
nordlynx_private_key for that client version, so `wgnord c` writes
`PrivateKey = DEPRECATED` and `wg setconf` rejects the config.

Upstream has not tagged a release since 0.2.2. A GitHub workflow bumps
the User-Agent version on master instead, so track master and add
unstableGitUpdater to keep following those bumps.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit aad28aa9372f578df42591c3f30737fe08a4ade8)
---
 pkgs/by-name/wg/wgnord/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wg/wgnord/package.nix b/pkgs/by-name/wg/wgnord/package.nix
index e2eaeb6a0fad..9afda20e68ce 100644
--- a/pkgs/by-name/wg/wgnord/package.nix
+++ b/pkgs/by-name/wg/wgnord/package.nix
@@ -10,18 +10,19 @@
   jq,
   lib,
   resholve,
+  unstableGitUpdater,
   wireguard-tools,
 }:
 
 resholve.mkDerivation (finalAttrs: {
   pname = "wgnord";
-  version = "0.2.2";
+  version = "0.2.2-unstable-2026-11-01";
 
   src = fetchFromGitHub {
     owner = "phirecc";
     repo = "wgnord";
-    rev = finalAttrs.version;
-    hash = "sha256-K7O3SI24bkaLuEF+7FmbXUx7H0gPKsLttEmSCc3PT2c=";
+    rev = "40dd4efea71b1843e8abe9f3b6931dfe1253f7a7";
+    hash = "sha256-uPNatCT5/anyRPljTzGombWsA2iY54Hjd3TpHwQTBX8=";
   };
 
   postPatch = ''
@@ -61,6 +62,10 @@ resholve.mkDerivation (finalAttrs: {
     ];
   };
 
+  # Upstream bumps the NordApp version sent as User-Agent without tagging
+  # releases. Outdated versions get "DEPRECATED" instead of a private key.
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "NordVPN Wireguard (NordLynx) client in POSIX shell";
     homepage = "https://github.com/phirecc/wgnord";
