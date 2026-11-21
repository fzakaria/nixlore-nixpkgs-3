From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] openttd-jgrpp: drop redundant patches override
Date: Sat, 21 Nov 2026 12:32:01 +0000
Message-ID: <591265.patch.e6e00fe70d22@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/e6e00fe70d2279768a7e0cd98c531da871ce29dc
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123201.P4p8bCBGpWF49Zu1DuL2a17sakV1-uE8hpz2V81jv2M@z>

---
 pkgs/by-name/op/openttd-jgrpp/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/op/openttd-jgrpp/package.nix b/pkgs/by-name/op/openttd-jgrpp/package.nix
index b7c2fc7c8990..4efe58eaa51b 100644
--- a/pkgs/by-name/op/openttd-jgrpp/package.nix
+++ b/pkgs/by-name/op/openttd-jgrpp/package.nix
@@ -18,9 +18,6 @@ openttd.overrideAttrs (
       hash = "sha256-bkoxpndR6eUoKotKaPKXZ5BG4Xza2DtBF4NL5wmLxH0=";
     };
 
-    # openttd's CMake 4.5 fix is already in this source
-    patches = [ ];
-
     buildInputs = oldAttrs.buildInputs ++ [ zstd ];
 
     buildFlags = [
