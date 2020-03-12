From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] octoprint: add passthru.python
Date: Thu, 12 Mar 2020 10:06:30 +0000
Message-ID: <82392.patch.d5fb3b4e28ca@nixpkgs.nixlore.dev>
In-Reply-To: <82392@nixpkgs.nixlore.dev>
References: <82392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82392/commits/d5fb3b4e28ca3ef4222a87996fddef97521c7318
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index 377c8544f666..3c192c124cbe 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -90,6 +90,8 @@ let
             "test_set_external_modification"
           ];
 
+          passthru.python = self.python;
+
           meta = with stdenv.lib; {
             homepage = "https://octoprint.org/";
             description = "The snappy web interface for your 3D printer";
