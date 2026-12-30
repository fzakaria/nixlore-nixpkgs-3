From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inkcut: disable pythonMetadataCheckHook
Date: Wed, 30 Dec 2026 13:17:52 +0000
Message-ID: <609423.patch.73bcd8862e23@nixpkgs.nixlore.dev>
In-Reply-To: <609423@nixpkgs.nixlore.dev>
References: <609423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609423/commits/73bcd8862e230deb52457a15348a629203ddaaca
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

until https://github.com/inkcut/inkcut/issues/461

part of #608011
---
 pkgs/by-name/in/inkcut/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/in/inkcut/package.nix b/pkgs/by-name/in/inkcut/package.nix
index 11dce158d80a..929a92d62e44 100644
--- a/pkgs/by-name/in/inkcut/package.nix
+++ b/pkgs/by-name/in/inkcut/package.nix
@@ -56,6 +56,10 @@ python3.pkgs.buildPythonApplication rec {
     "inkcut.preview"
   ];
 
+  # Until https://github.com/inkcut/inkcut/issues/461
+  # is resolved (likely next post-2.1.8 release)
+  dontCheckPythonMetadata = true;
+
   dontWrapQtApps = true;
 
   preFixup = ''
