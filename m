From: "guicybercode" <euguigom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quodlibet: skip the python metadata check for the variant pnames
Date: Tue, 29 Dec 2026 22:31:23 +0000
Message-ID: <609177.patch.5eed9976cfcc@nixpkgs.nixlore.dev>
In-Reply-To: <609177@nixpkgs.nixlore.dev>
References: <609177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609177/commits/5eed9976cfcc0cc763c4ed91889decd56c92751c
X-GitHub-Login: guicybercode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quodlibet-full, quodlibet-xine-full, quodlibet-xine and
quodlibet-without-gst-plugins add a suffix to pname, while the Python
distribution is called quodlibet. pythonMetadataCheckPhase looks up the
distribution by pname and fails with "No package metadata was found for
quodlibet-full".

Set dontCheckPythonMetadata when a tag is used, as the other packages with
variant pnames do. The check still runs for the base package.

Fixes #609077
---
 pkgs/applications/audio/quodlibet/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 6169917a7d09..d71528d2bbdd 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -50,6 +50,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   version = "4.7.1";
   pyproject = true;
 
+  # the Python distribution is called quodlibet, only the derivation pname carries the variant suffix
+  dontCheckPythonMetadata = tag != "";
+
   outputs = [
     "out"
     "doc"
