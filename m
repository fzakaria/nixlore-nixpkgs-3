From: "Nick Sweeting" <git@sweeting.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] {podcast-archiver,sharepoint-to-text}: use top-level fetchPypi
Date: Thu, 17 Dec 2026 11:13:29 +0000
Message-ID: <603641.patch.b1dd8c92599a@nixpkgs.nixlore.dev>
In-Reply-To: <603641@nixpkgs.nixlore.dev>
References: <603641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603641/commits/b1dd8c92599af868fa3384352f465977e7188464
X-GitHub-Login: pirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217111329.GxNmL8n2ZUjgLZzPdITuJHBl42gh56uWejkN6aYF6mI@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/po/podcast-archiver/package.nix   | 3 ++-
 pkgs/by-name/sh/sharepoint-to-text/package.nix | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podcast-archiver/package.nix b/pkgs/by-name/po/podcast-archiver/package.nix
index 9c6d7e509a4b..17619baf7765 100644
--- a/pkgs/by-name/po/podcast-archiver/package.nix
+++ b/pkgs/by-name/po/podcast-archiver/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchPypi,
   python3Packages,
   versionCheckHook,
 }:
@@ -7,7 +8,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "podcast-archiver";
   version = "2.3.5";
   pyproject = true;
-  src = python3Packages.fetchPypi {
+  src = fetchPypi {
     pname = "podcast_archiver";
     inherit (finalAttrs) version;
     hash = "sha256-HBV98SAtHOBeIwPX1ynk4eh7ogLLpvUcYCSziiI2uTc=";
diff --git a/pkgs/by-name/sh/sharepoint-to-text/package.nix b/pkgs/by-name/sh/sharepoint-to-text/package.nix
index 12f98fa42e9b..a766d83e6095 100644
--- a/pkgs/by-name/sh/sharepoint-to-text/package.nix
+++ b/pkgs/by-name/sh/sharepoint-to-text/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchPypi,
   python3Packages,
   versionCheckHook,
 }:
@@ -7,7 +8,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sharepoint-to-text";
   version = "3.0.0";
   pyproject = true;
-  src = python3Packages.fetchPypi {
+  src = fetchPypi {
     pname = "sharepoint_to_text";
     inherit (finalAttrs) version;
     hash = "sha256-fb/odqNfIg3kOGg8osKJ2V5c8RiqMPZLNce1FQfwKDw=";
