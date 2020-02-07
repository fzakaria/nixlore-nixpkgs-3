From: "Matt Layher" <mdlayher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/corerad: update advertisement argument
Date: Fri, 07 Feb 2020 03:05:52 +0000
Message-ID: <79409.patch.d11711461655@nixpkgs.nixlore.dev>
In-Reply-To: <79409@nixpkgs.nixlore.dev>
References: <79409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79409/commits/d117114616554b63e884c25d3f33a15df2f47b1a
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/corerad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/corerad.nix b/nixos/tests/corerad.nix
index 950c9abc8994..741fa448f680 100644
--- a/nixos/tests/corerad.nix
+++ b/nixos/tests/corerad.nix
@@ -17,7 +17,7 @@ import ./make-test-python.nix (
             configFile = pkgs.writeText "corerad.toml" ''
               [[interfaces]]
               name = "eth1"
-              send_advertisements = true
+              advertise = true
                 [[interfaces.prefix]]
                 prefix = "::/64"
             '';
