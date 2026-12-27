From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freshrss: 1.31.0 -> 1.31.1
Date: Sun, 27 Dec 2026 15:02:00 +0000
Message-ID: <608086.patch.fe3632189711@nixpkgs.nixlore.dev>
In-Reply-To: <608086@nixpkgs.nixlore.dev>
References: <608086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608086/commits/fe3632189711a37e31675b9cf60312fbdd461125
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c3d4adf2fe7133388f4b43e0cb176eee5dd398df)
---
 nixos/tests/freshrss/extensions.nix        | 4 ++--
 pkgs/servers/web-apps/freshrss/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/freshrss/extensions.nix b/nixos/tests/freshrss/extensions.nix
index c5dda9b858e4..f701fdf22985 100644
--- a/nixos/tests/freshrss/extensions.nix
+++ b/nixos/tests/freshrss/extensions.nix
@@ -25,13 +25,13 @@
 
     machine.wait_for_unit("multi-user.target")
     machine.wait_for_open_port(80)
-    response = machine.succeed("curl --fail-with-body --silent http://localhost:80/i/?c=extension")
+    response = machine.succeed("curl --fail-with-body --silent --cookie-jar cookies http://localhost:80/i/?c=extension")
     assert '<span class="ext_name disabled">YouTube Video Feed</span>' in response, "Extension not present in extensions page."
 
     # enable Title-Wrap extension
     tree = etree.HTML(response)
     csrf = json.loads(tree.xpath('//script[@id="jsonVars"]/text()')[0])["context"]["csrf"]
-    machine.succeed(f"curl --fail-with-body --silent 'http://localhost:80/i/?c=extension&a=enable&e=Title-Wrap' -d '_csrf={csrf}'")
+    response = machine.succeed(f"curl --fail-with-body --silent --cookie cookies --location 'http://localhost:80/i/?c=extension&a=enable&e=Title-Wrap' -d '_csrf={csrf}'")
     # verify that the Title-Wrap css is accessible.
     machine.succeed("curl --fail-with-body --silent 'http://localhost:80/ext.php?1=&f=xExtension-TitleWrap/static/title_wrap.css'")
   '';
diff --git a/pkgs/servers/web-apps/freshrss/default.nix b/pkgs/servers/web-apps/freshrss/default.nix
index 8540976bc42b..8f68a571c990 100644
--- a/pkgs/servers/web-apps/freshrss/default.nix
+++ b/pkgs/servers/web-apps/freshrss/default.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "FreshRSS";
-  version = "1.31.0";
+  version = "1.31.1";
 
   src = fetchFromGitHub {
     owner = "FreshRSS";
     repo = "FreshRSS";
     rev = version;
-    hash = "sha256-JBiARQlPQ3m1mHELQGMCcJCurDFehEfk9qPf91dYfpo=";
+    hash = "sha256-w2iufl3jBEoW0AA08MCjHQk2ZiU80/mtPafIzAiusOY=";
   };
 
   postPatch = ''
