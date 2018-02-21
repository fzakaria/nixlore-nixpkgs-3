From: "Johannes Frankenau" <johannes@frankenau.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox: fix extensionPack's hash, fixes #34846
Date: Wed, 21 Feb 2018 11:53:58 +0000
Message-ID: <35271.patch.52954de51fb8@nixpkgs.nixlore.dev>
In-Reply-To: <35271@nixpkgs.nixlore.dev>
References: <35271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35271/commits/52954de51fb8c5a0795a3a7b8f21322da256f9c3
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virtualbox/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 974cf7b655a1..9914764fedc4 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -19,7 +19,8 @@ let
   python = python2;
   buildType = "release";
   # Manually sha256sum the extensionPack file, must be hex!
-  extpack = "13n6d6wca3bnvqc1q0bapgwfjmfqm19nxn9c0vbzd28c4l88j991";
+  # Thus do not use `nix-prefetch-url` but instead plain old `sha256sum`.
+  extpack = "21258910250c89f6d7062cd96e53a8d855e9f8bb6a011c18de760dc5b869c68e";
   extpackRev = "120294";
   main = "0agjldjn01p4x54m53db50xwamrphl7iqcrika3wa04rvlb36f40";
   version = "5.1.32";
