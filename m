From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-synapse: 0.17.1 -> 0.17.3
Date: Sun, 13 Nov 2016 13:40:06 +0000
Message-ID: <20381.patch.c6f8d2fb7d0e@nixpkgs.nixlore.dev>
In-Reply-To: <20381@nixpkgs.nixlore.dev>
References: <20381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20381/commits/c6f8d2fb7d0e4bbc1a215ab37fb04514173f6bb4
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes security fixes, see

  https://github.com/matrix-org/synapse/releases/tag/v0.17.2
---
 pkgs/servers/matrix-synapse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 57abffa601fc..b01062d06351 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -12,13 +12,13 @@ let
 in
 buildPythonApplication rec {
   name = "matrix-synapse-${version}";
-  version = "0.17.1";
+  version = "0.17.3";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "synapse";
     rev = "v${version}";
-    sha256 = "04wl6lznffxhvfq52cmbg2amkl03454wyaqc17i0zlc6b0p14dli";
+    sha256 = "0r7v2g3czi21q5w4yldr92rbyzprhqk75y43xnmcy2r8wjjhp9qa";
   };
 
   patches = [ ./matrix-synapse.patch ];
