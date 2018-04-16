From: "Brian McKenna" <bmckenna@atlassian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.yeelight: init at 0.4.0
Date: Mon, 16 Apr 2018 22:57:55 +0000
Message-ID: <39023.patch.341d397b0fbb@nixpkgs.nixlore.dev>
In-Reply-To: <39023@nixpkgs.nixlore.dev>
References: <39023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39023/commits/341d397b0fbb92170447d1d3bdd79206ac99ec9c
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/home-assistant/component-packages.nix |  2 +-
 pkgs/top-level/python-packages.nix                | 15 +++++++++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 718fd3cc6a91..3b5850a61b3a 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -151,7 +151,7 @@
     "light.tikteck" = ps: with ps; [  ];
     "light.tplink" = ps: with ps; [  ];
     "light.xiaomi_miio" = ps: with ps; [ construct ];
-    "light.yeelight" = ps: with ps; [  ];
+    "light.yeelight" = ps: with ps; [ yeelight ];
     "light.yeelightsunflower" = ps: with ps; [  ];
     "light.zengge" = ps: with ps; [  ];
     "linode" = ps: with ps; [ linode-api ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d1ee00515cbd..53d3ed558a77 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18304,6 +18304,21 @@ EOF
   h11 = callPackage ../development/python-modules/h11 { };
 
   python-docx = callPackage ../development/python-modules/python-docx { };
+
+  yeelight = buildPythonPackage rec {
+    name = "yeelight-${version}";
+    version = "0.4.0";
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/y/yeelight/${name}.tar.gz";
+      sha256 = "0v5glz4q52w3p51c2yc3pfjlscbnbjq7lkb6j8cz7kkd5pprpp6f";
+    };
+    propagatedBuildInputs = with self; [ future enum-compat ];
+    meta = {
+      homepage = https://gitlab.com/stavros/python-yeelight;
+      description = "A Python library for controlling YeeLight WiFi RGB bulbs";
+      license = licenses.bsd2;
+    };
+  };
 });
 
 in fix' (extends overrides packages)
