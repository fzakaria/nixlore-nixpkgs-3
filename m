From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] addressing review: adding defaultText
Date: Wed, 04 Sep 2019 08:18:52 +0000
Message-ID: <68092.patch.aa4c1298c690@nixpkgs.nixlore.dev>
In-Reply-To: <68092@nixpkgs.nixlore.dev>
References: <68092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68092/commits/aa4c1298c6908760bd3f9be39176c074063b1a46
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/mptcp/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/mptcp/default.nix b/nixos/modules/services/networking/mptcp/default.nix
index 25455dfe04b8..83b56664d86d 100644
--- a/nixos/modules/services/networking/mptcp/default.nix
+++ b/nixos/modules/services/networking/mptcp/default.nix
@@ -17,8 +17,9 @@ in
     package = mkOption {
       type = types.package;
       default = pkgs.linux_mptcp;
+      defaultText = "pkgs.linux_mptcp";
       description = ''
-        Default mptcp kernel to use.
+        Default MPTCP kernel to use.
       '';
     };
 
