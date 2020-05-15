From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] discount: fix build with build host by default
Date: Fri, 15 May 2020 21:18:52 +0000
Message-ID: <87909.patch.2791623a7e39@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909/commits/2791623a7e392bd633092b39c5836b8aa5b4fecf
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/discount/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/text/discount/default.nix b/pkgs/tools/text/discount/default.nix
index 7422b445d818..328b917ef26a 100644
--- a/pkgs/tools/text/discount/default.nix
+++ b/pkgs/tools/text/discount/default.nix
@@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-S6OVKYulhvEPRqNXBsvZ7m2W4cbdnrpZKPAo3SfD+9s=";
   };
 
+  strictDeps = true;
+
+  # uses a custom configure script
+  # Bad option --build=x86_64-unknown-linux-gnu.
+  configurePlatforms = [ ];
   patches = [ ./fix-configure-path.patch ];
   configureScript = "./configure.sh";
   configureFlags = [
