From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubelogin: 0.2.22 -> 0.2.23
Date: Fri, 18 Dec 2026 22:56:05 +0000
Message-ID: <604437.patch.324a3588fe62@nixpkgs.nixlore.dev>
In-Reply-To: <604437@nixpkgs.nixlore.dev>
References: <604437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604437/commits/324a3588fe62df279c6471bd407fffa1950a7a66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubelogin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubelogin/package.nix b/pkgs/by-name/ku/kubelogin/package.nix
index 460af67849b3..fc2302a28eab 100644
--- a/pkgs/by-name/ku/kubelogin/package.nix
+++ b/pkgs/by-name/ku/kubelogin/package.nix
@@ -10,20 +10,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubelogin";
-  version = "0.2.22";
+  version = "0.2.23";
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "kubelogin";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lXNKb6F9Q+FA+WlqBZe9/fbcg7HgfcgTdI8A8WBoGuA=";
+    hash = "sha256-G3GNadOMRVlYjo4OKBuKuEkeqOsRBCyzW5wg0EdBzpg=";
   };
 
   patches = [
     ./disable-nix-incompatible-test.patch
   ];
 
-  vendorHash = "sha256-S5seDNIrtjt+MOJ2C8tVCEWy7FpDP8qjb9MTFMrkEJ0=";
+  vendorHash = "sha256-VKbreMONHPFuWsbo7s7nqyY83jh3yOwtCbZGc88UD60=";
 
   # hack/changelog-generator is a separate Go module since 0.2.15
   subPackages = [ "." ];
