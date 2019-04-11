From: "eyjhbb@gmail.com" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] displaylink: mark broken on 19.03
Date: Thu, 11 Apr 2019 14:55:14 +0000
Message-ID: <59313.patch.d73476dbe4d6@nixpkgs.nixlore.dev>
In-Reply-To: <59313@nixpkgs.nixlore.dev>
References: <59313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59313/commits/d73476dbe4d65b5fe7fc65814d459034b49b577d
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/displaylink/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
index 9da5170c2e5d..5bb2c34f8778 100644
--- a/pkgs/os-specific/linux/displaylink/default.nix
+++ b/pkgs/os-specific/linux/displaylink/default.nix
@@ -71,4 +71,7 @@ in stdenv.mkDerivation rec {
     license = licenses.unfree;
     homepage = http://www.displaylink.com/;
   };
+
+  # see issue https://github.com/NixOS/nixpkgs/issues/59312
+  meta.broken = true;
 }
