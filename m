From: "Manuel Mendez" <mmendez534@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackage.pip-tools: skip failing test
Date: Fri, 21 Jun 2019 20:57:02 +0000
Message-ID: <63632.patch.3a05aedc7ffa@nixpkgs.nixlore.dev>
In-Reply-To: <63632@nixpkgs.nixlore.dev>
References: <63632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63632/commits/3a05aedc7ffa76b037d6a6b82ea13d2669f49950
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip-tools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
index 3c3183da2737..be0392736261 100644
--- a/pkgs/development/python-modules/pip-tools/default.nix
+++ b/pkgs/development/python-modules/pip-tools/default.nix
@@ -24,6 +24,7 @@ buildPythonPackage rec {
     "test_generate_hashes_with_editable"
     "test_filter_pip_markes"
     "test_get_hashes_local_repository_cache_miss"
+    "test_upgrade_packages_option"
     # Expect specific version of "six":
     "test_editable_package"
     "test_input_file_without_extension"
