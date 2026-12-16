From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.text2date: init at 0.1.3
Date: Wed, 16 Dec 2026 04:50:47 +0000
Message-ID: <603055.patch.26fc557e67bd@nixpkgs.nixlore.dev>
In-Reply-To: <603055@nixpkgs.nixlore.dev>
References: <603055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603055/commits/26fc557e67bdd61a608df5e519159941c3845a9f
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Desktop, claude-opus-5-5
---
 .../python-modules/text2date/default.nix      | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/text2date/default.nix

diff --git a/pkgs/development/python-modules/text2date/default.nix b/pkgs/development/python-modules/text2date/default.nix
new file mode 100644
index 000000000000..169e5a136124
--- /dev/null
+++ b/pkgs/development/python-modules/text2date/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  numpy,
+  threadpoolctl,
+  tzdata,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "text2date";
+  version = "0.1.3";
+  pyproject = true;
+
+  # The model weights are not in git (upstream fetches them from Hugging Face
+  # before building), but the sdist bundles them
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-e9kEq7kimXuJcqJv+eJ7d2uO7z2teBuQ1lJjkrDiWrs=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    numpy
+    threadpoolctl
+    tzdata
+  ];
+
+  pythonImportsCheck = [ "text2date" ];
+
+  meta = {
+    description = "Finds the date ranges in a question (\"last week\", \"early 2024\") with a small numpy model";
+    homepage = "https://github.com/hindsightai/text2date";
+    changelog = "https://github.com/hindsightai/text2date/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ brudel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4aac9b95c65..9d5f446d62d2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21098,6 +21098,8 @@ self: super: with self; {
 
   text-unidecode = callPackage ../development/python-modules/text-unidecode { };
 
+  text2date = callPackage ../development/python-modules/text2date { };
+
   text2digits = callPackage ../development/python-modules/text2digits { };
 
   textacy = callPackage ../development/python-modules/textacy { };
