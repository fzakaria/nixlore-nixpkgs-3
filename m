From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] time.timeZone: default to GMT
Date: Tue, 19 Dec 2017 22:45:19 +0000
Message-ID: <32868.patch.014dcb0e9412@nixpkgs.nixlore.dev>
In-Reply-To: <32868@nixpkgs.nixlore.dev>
References: <32868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32868/commits/014dcb0e9412e94b0856bd7a3beb879b5bf5ba5d
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/timezone.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/timezone.nix b/nixos/modules/config/timezone.nix
index b15948f6e2e5..a44848af7985 100644
--- a/nixos/modules/config/timezone.nix
+++ b/nixos/modules/config/timezone.nix
@@ -17,7 +17,7 @@ in
     time = {
 
       timeZone = mkOption {
-        default = null;
+        default = "GMT";
         type = timezone;
         example = "America/New_York";
         description = ''
