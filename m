From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.co2signal: drop
Date: Fri, 25 Dec 2026 01:10:54 +0000
Message-ID: <607097.patch.f54f918bfe47@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/f54f918bfe47b1bf669342f6cd98c09fe16791cf
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/co2signal/default.nix      | 34 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/co2signal/default.nix

diff --git a/pkgs/development/python-modules/co2signal/default.nix b/pkgs/development/python-modules/co2signal/default.nix
deleted file mode 100644
index 171e16f8b920..000000000000
--- a/pkgs/development/python-modules/co2signal/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  requests,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "co2signal";
-  version = "0.4.2";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) version;
-    pname = "CO2Signal";
-    hash = "sha256-8YdYbknLICRrZloGUZuscv5e1LIDZBcCPKZs6EMaNuo=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ requests ];
-  # Modules has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "CO2Signal" ];
-
-  meta = {
-    description = "Package to access the CO2 Signal API";
-    homepage = "https://github.com/danielsjf/CO2Signal";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ plabadens ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4d42ebe1f157..cbc74e7a1d06 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -202,6 +202,7 @@ mapAliases {
   class-registry = throw "'class-registry' has been renamed to/replaced by 'phx-class-registry'"; # Converted to throw 2025-10-29
   click-datetime = throw "'click-datetime' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   cmd2_4 = cmd2; # added 2026-11-14
+  co2signal = throw "'co2signal' was removed because Home Assistant now uses 'aioelectricitymaps'"; # added 2026-12-24
   ColanderAlchemy = throw "'ColanderAlchemy' has been renamed to/replaced by 'colanderalchemy'"; # Converted to throw 2025-10-29
   command_runner = throw "'command_runner' has been renamed to/replaced by 'command-runner'"; # Converted to throw 2025-10-29
   commitizen = throw "commitizen has been promoted to a top-level attribute name: `pkgs.commitizen`"; # added 2025-09-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a68c73bdab85..992cc6d16012 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3389,8 +3389,6 @@ self: super: with self; {
 
   cnvkit = callPackage ../development/python-modules/cnvkit { };
 
-  co2signal = callPackage ../development/python-modules/co2signal { };
-
   coal = callPackage ../development/python-modules/coal { inherit (pkgs) coal; };
 
   coapthon3 = callPackage ../development/python-modules/coapthon3 { };
