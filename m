From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.raincloudy: drop
Date: Fri, 25 Dec 2026 01:11:46 +0000
Message-ID: <607097.patch.a58367251ec2@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/a58367251ec21708e1ac4c2dee23c0f80f12fefb
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/raincloudy/default.nix     | 84 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 86 deletions(-)
 delete mode 100644 pkgs/development/python-modules/raincloudy/default.nix

diff --git a/pkgs/development/python-modules/raincloudy/default.nix b/pkgs/development/python-modules/raincloudy/default.nix
deleted file mode 100644
index 80ac838b8312..000000000000
--- a/pkgs/development/python-modules/raincloudy/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  aiohttp,
-  aioresponses,
-  beautifulsoup4,
-  buildPythonPackage,
-  fetchFromGitHub,
-  html5lib,
-  pytest-asyncio,
-  pytest-aiohttp,
-  pytestCheckHook,
-  pythonAtLeast,
-  requests,
-  requests-mock,
-  setuptools,
-  setuptools-scm,
-  urllib3,
-}:
-
-buildPythonPackage rec {
-  pname = "raincloudy";
-  version = "1.2.0";
-  format = "setuptools";
-  pypriject = true;
-
-  # https://github.com/vanstinator/raincloudy/issues/65
-  disabled = pythonAtLeast "3.12";
-
-  src = fetchFromGitHub {
-    owner = "vanstinator";
-    repo = "raincloudy";
-    tag = version;
-    hash = "sha256-qCkBVirM09iA1sXiOB9FJns8bHjQq7rRk8XbRWrtBDI=";
-  };
-
-  postPatch = ''
-    # https://github.com/vanstinator/raincloudy/pull/60
-    substituteInPlace setup.py \
-      --replace-fail "bs4" "beautifulsoup4" \
-
-    # fix raincloudy.aio package discovery, by relying on
-    # autodiscovery instead.
-    sed -i '/packages=/d' setup.py
-  '';
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [
-    aiohttp
-    requests
-    beautifulsoup4
-    urllib3
-    html5lib
-  ];
-
-  nativeCheckInputs = [
-    aioresponses
-    pytest-asyncio
-    pytest-aiohttp
-    pytestCheckHook
-    requests-mock
-  ];
-
-  pythonImportsCheck = [
-    "raincloudy"
-    "raincloudy.aio"
-  ];
-
-  disabledTests = [
-    # Test requires network access
-    "test_attributes"
-  ];
-
-  meta = {
-    description = "Module to interact with Melnor RainCloud Smart Garden Watering Irrigation Timer";
-    homepage = "https://github.com/vanstinator/raincloudy";
-    changelog = "https://github.com/vanstinator/raincloudy/releases/tag/${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index df800a9fb096..10fb648c8e5f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -814,6 +814,7 @@ mapAliases {
   radicale_infcloud = throw "'radicale_infcloud' has been renamed to/replaced by 'radicale-infcloud'"; # Converted to throw 2025-10-29
   radio_beam = throw "'radio_beam' has been renamed to/replaced by 'radio-beam'"; # Converted to throw 2025-10-29
   rainbowstream = throw "'rainbowstream' has been removed because the Twitter streaming API it depends on was retired"; # Added 2026-09-06
+  raincloudy = throw "'raincloudy' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   random-user-agent = throw "random-user-agent has been removed as it was abandoned upstream in 2018; use fake-useragent instead"; # Added 2025-10-17
   raylib-python-cffi = raylib; # added 2026-09-07
   readme_renderer = throw "'readme_renderer' has been renamed to/replaced by 'readme-renderer'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb1288a0b3de..baaa310cd2b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18154,8 +18154,6 @@ self: super: with self; {
 
   rainbowminer-api-client = callPackage ../development/python-modules/rainbowminer-api-client { };
 
-  raincloudy = callPackage ../development/python-modules/raincloudy { };
-
   ramlfications = callPackage ../development/python-modules/ramlfications { };
 
   random2 = callPackage ../development/python-modules/random2 { };
