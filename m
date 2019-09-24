From: "Christine Koppelt" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] addressing remarks from @peterhoeg ( thinkfan: 0.9.3 -> 1.0.2)
Date: Tue, 24 Sep 2019 19:33:34 +0000
Message-ID: <69375.patch.3966d0d30091@nixpkgs.nixlore.dev>
In-Reply-To: <69375@nixpkgs.nixlore.dev>
References: <69375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69375/commits/3966d0d30091a9113f76f2e96e33196784c3caf0
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/thinkfan/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/system/thinkfan/default.nix b/pkgs/tools/system/thinkfan/default.nix
index 60d47dab20e6..e0a061a45b88 100644
--- a/pkgs/tools/system/thinkfan/default.nix
+++ b/pkgs/tools/system/thinkfan/default.nix
@@ -31,6 +31,9 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
+    description = "A minimalist fan control program. Originally designed
+specifically for IBM/Lenovo Thinkpads, it now supports any kind of system via
+the sysfs hwmon interface (/sys/class/hwmon).";
     license = licenses.gpl3;
     homepage = "https://github.com/vmatare/thinkfan";
     maintainers = with maintainers; [ domenkozar ];
