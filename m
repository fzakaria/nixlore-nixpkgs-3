From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] octoprint: jailbreak Jinja2
Date: Fri, 24 Feb 2017 23:13:35 +0000
Message-ID: <23158.patch.0c50a629122c@nixpkgs.nixlore.dev>
In-Reply-To: <23158@nixpkgs.nixlore.dev>
References: <23158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23158/commits/0c50a629122c39b1f561b9e0a784b18b20287398
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index 9e287bf6fd5b..e5c35c5290d6 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -92,6 +92,7 @@ in pythonPackages.buildPythonApplication rec {
       -e 's,Click>=[^"]*,Click,g' \
       -e 's,websocket-client>=[^"]*,websocket-client,g' \
       -e 's,scandir>=[^"]*,scandir,g' \
+      -e 's,Jinja2>=[^"]*,Jinja2,g' \
       setup.py
   '';
 
