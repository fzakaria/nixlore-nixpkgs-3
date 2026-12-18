From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.parseque: 0.3.1 -> 0.3.2
Date: Fri, 18 Dec 2026 20:20:10 +0000
Message-ID: <604383.patch.2e578cfd5fe0@nixpkgs.nixlore.dev>
In-Reply-To: <604383@nixpkgs.nixlore.dev>
References: <604383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604383/commits/2e578cfd5fe060df71b4f28b3069d6030fe8d934
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/parseque/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/parseque/default.nix b/pkgs/development/rocq-modules/parseque/default.nix
index 818e7d042adc..86b571c23b30 100644
--- a/pkgs/development/rocq-modules/parseque/default.nix
+++ b/pkgs/development/rocq-modules/parseque/default.nix
@@ -18,13 +18,14 @@ let
         case = case: out: { inherit case out; };
       in
       lib.switch rocq-core.rocq-version [
-        (case (lib.versions.range "9.0" "9.3") "0.3.1")
+        (case (lib.versions.range "9.0" "9.3") "0.3.2")
         (case (lib.versions.range "8.16" "8.20") "0.2.2")
       ] null;
 
     release."0.2.2".hash = "sha256-O50Rs7Yf1H4wgwb7ltRxW+7IF0b04zpfs+mR83rxT+E=";
     release."0.3.0".sha256 = "sha256-W2eenv5Q421eVn2ubbninFmmdT875f3w/Zs7yGHUKP4=";
     release."0.3.1".sha256 = "sha256-t7nHpHl6E3iXkhMO0A53URmKVpWENjf/VODVXjD9Y1A=";
+    release."0.3.2".hash = "sha256-L6Vi3l1bjsGL8IHqA6tt+Wr/fjNFCJF4wDBED6cNbnQ=";
 
     propagatedBuildInputs = [ stdlib ];
 
