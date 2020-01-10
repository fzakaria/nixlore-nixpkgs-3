From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefoxPackages.icecat: mark as insecure
Date: Fri, 10 Jan 2020 19:26:21 +0000
Message-ID: <77464.patch.7b5a1c9e4859@nixpkgs.nixlore.dev>
In-Reply-To: <77464@nixpkgs.nixlore.dev>
References: <77464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77464/commits/7b5a1c9e4859f4bd4b46689c5b62e3a49613bf42
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's based on 60.3.0, whose support ended around October 2019.

(cherry picked from commit 0e75514442205a4ec7e087652ae842a65b02b907)
---
 pkgs/applications/networking/browsers/firefox/packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index f119772b737e..19a76ea56928 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -174,6 +174,7 @@ in {
       ./no-buildconfig.patch
       missing-documentation-patch
     ];
+    meta.knownVulnerabilities = [ "Support ended around October 2019." ];
   };
 
   # Similarly to firefox-esr-52 above.
