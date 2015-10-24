From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darwin: watchdog: add required inputs
Date: Sat, 24 Oct 2015 20:23:20 +0000
Message-ID: <10584.patch.a63fa1f1f56a@nixpkgs.nixlore.dev>
In-Reply-To: <10584@nixpkgs.nixlore.dev>
References: <10584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10584/commits/a63fa1f1f56a49bf28a15e72a2835d921b475826
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b463bf5a6e7..ded26e1a1cff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5308,6 +5308,11 @@ let
     name = "watchdog-${version}";
     version = "0.8.3";
 
+    buildInputs = stdenv.lib.optionals stdenv.isDarwin [
+      pkgs.darwin.apple_sdk.frameworks.CoreServices
+      pkgs.darwin.cf-private
+    ];
+
     propagatedBuildInputs = with self; [ argh pathtools pyyaml ];
 
     doCheck = false;
