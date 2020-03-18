From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsyslog: remove libksi from default build because it is broken
Date: Wed, 18 Mar 2020 12:28:40 +0000
Message-ID: <82848.patch.96e221d6dbc6@nixpkgs.nixlore.dev>
In-Reply-To: <82848@nixpkgs.nixlore.dev>
References: <82848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82848/commits/96e221d6dbc645befb3185cfbf89711b846bc30c
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bdd33bc3aa114a0218af7c68a7cb4571582ad996)
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 245f60c4108d..edc898205f6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2130,6 +2130,7 @@ in
 
   rsyslog = callPackage ../tools/system/rsyslog {
     hadoop = null; # Currently Broken
+    libksi = null; # Currently Broken
   };
 
   rsyslog-light = rsyslog.override {
