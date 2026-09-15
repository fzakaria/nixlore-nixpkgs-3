From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] octoprint.plugins.obico: 2.5.0 -> 2.7.0
Date: Tue, 15 Sep 2026 07:05:16 +0000
Message-ID: <563470.patch.45683563cf83@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/45683563cf835b40083b77ecf9f056ed8026defc
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switches to format = "pyproject": upstream dropped setup.py for
a pyproject.toml-only build (setuptools backend) in this range.

Diff: https://github.com/TheSpaghettiDetective/OctoPrint-Obico/compare/2.5.0...2.7.0

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index e7fed8cea77b..8681fa55914e 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -338,16 +338,20 @@ in
 
   obico = buildPlugin rec {
     pname = "obico";
-    version = "2.5.0";
-    format = "setuptools";
+    version = "2.7.0";
+    # Upstream switched from setup.py to a pyproject.toml-only build
+    # (setuptools backend) somewhere between 2.5.0 and this release.
+    format = "pyproject";
 
     src = fetchFromGitHub {
       owner = "TheSpaghettiDetective";
       repo = "OctoPrint-Obico";
       rev = version;
-      sha256 = "sha256-cAUXe/lRTqYuWnrRiNDuDjcayL5yV9/PtTd9oeSC8KA=";
+      sha256 = "sha256-dkBnrnyw153+z3cj0/h5E/onZropi1K1vtI5lgp88rQ=";
     };
 
+    build-system = with super; [ setuptools ];
+
     propagatedBuildInputs = with super; [
       backoff
       sentry-sdk
