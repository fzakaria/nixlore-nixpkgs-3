From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicode-paracode: fix build by renaming to unicode
Date: Tue, 29 Dec 2026 17:28:52 +0000
Message-ID: <609031.patch.6723d44116ef@nixpkgs.nixlore.dev>
In-Reply-To: <609031@nixpkgs.nixlore.dev>
References: <609031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609031/commits/6723d44116ef162137363ece4bf1d00a09569f96
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicode-paracode/package.nix | 57 --------------------
 pkgs/by-name/un/unicode/package.nix          | 57 ++++++++++++++++++++
 pkgs/top-level/aliases.nix                   |  1 +
 3 files changed, 58 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/un/unicode-paracode/package.nix
 create mode 100644 pkgs/by-name/un/unicode/package.nix

diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
deleted file mode 100644
index ffd7de1ce02d..000000000000
--- a/pkgs/by-name/un/unicode-paracode/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-  installShellFiles,
-  gitUpdater,
-  unicode-character-database,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "unicode-paracode";
-  version = "3.2-unstable-2025-01-31";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "garabik";
-    repo = "unicode";
-    rev = "7df103ee988bbfe999f457e23cbc0e954dd0e813";
-    hash = "sha256-4u/tp+KQMfgo8zS4INB8MJBOLgHqMBj3Tk2yj7Sp3YU=";
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  build-system = with python3Packages; [ setuptools ];
-
-  postFixup = ''
-    mkdir -p "$out/share/unicode"
-    ln -s "${unicode-character-database}/share/unicode/UnicodeData.txt" "$out/share/unicode/UnicodeData.txt"
-    # We want to keep /usr/share/unicode in the list for the Unihan files
-    substituteInPlace "$out/bin/.unicode-wrapped" \
-      --replace-fail "'/usr/share/unicode', " "'$out/share/unicode', '/usr/share/unicode', "
-  '';
-
-  postInstall = ''
-    installManPage paracode.1 unicode.1
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-
-    echo Testing: $out/bin/unicode --brief z
-    diff -u <(echo z U+007A LATIN SMALL LETTER Z) <($out/bin/unicode --brief z 2>&1) && echo Success
-
-    runHook postCheck
-  '';
-
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  meta = {
-    description = "Display unicode character properties";
-    homepage = "https://github.com/garabik/unicode";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.woffs ];
-    mainProgram = "unicode";
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/un/unicode/package.nix b/pkgs/by-name/un/unicode/package.nix
new file mode 100644
index 000000000000..1524a5026777
--- /dev/null
+++ b/pkgs/by-name/un/unicode/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  installShellFiles,
+  gitUpdater,
+  unicode-character-database,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "unicode";
+  version = "3.2-unstable-2025-01-31";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "garabik";
+    repo = "unicode";
+    rev = "7df103ee988bbfe999f457e23cbc0e954dd0e813";
+    hash = "sha256-4u/tp+KQMfgo8zS4INB8MJBOLgHqMBj3Tk2yj7Sp3YU=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  build-system = with python3Packages; [ setuptools ];
+
+  postFixup = ''
+    mkdir -p "$out/share/unicode"
+    ln -s "${unicode-character-database}/share/unicode/UnicodeData.txt" "$out/share/unicode/UnicodeData.txt"
+    # We want to keep /usr/share/unicode in the list for the Unihan files
+    substituteInPlace "$out/bin/.unicode-wrapped" \
+      --replace-fail "'/usr/share/unicode', " "'$out/share/unicode', '/usr/share/unicode', "
+  '';
+
+  postInstall = ''
+    installManPage paracode.1 unicode.1
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    echo Testing: $out/bin/unicode --brief z
+    diff -u <(echo z U+007A LATIN SMALL LETTER Z) <($out/bin/unicode --brief z 2>&1) && echo Success
+
+    runHook postCheck
+  '';
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Display unicode character properties";
+    homepage = "https://github.com/garabik/unicode";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.woffs ];
+    mainProgram = "unicode";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7881b2651e5d..b6125512fef1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2970,6 +2970,7 @@ mapAliases {
   ugarit-manifest-maker = throw "'ugarit-manifest-maker' has been removed because it is unmaintained"; # Added 2026-05-07
   uhttpmock_1_0 = warnAlias "'uhttpmock_1_0' has been renamed to 'uhttpmock'" uhttpmock; # Added 2026-05-30
   unicap = throw "'unicap' has been removed because it is unmaintained"; # Added 2025-05-17
+  unicode-paracode = warnAlias "'unicode-paracode' has been renamed to 'unicode'" unicode; # Added 2026-12-29
   unicorn-angr = throw "'unicorn-angr' has been removed as angr now uses upstream unicorn"; # Added 2026-08-20
   unifi-poller = throw "'unifi-poller' has been renamed to/replaced by 'unpoller'"; # Converted to throw 2025-10-27
   unifiedpush-common-proxies = warnAlias "'unifiedpush-common-proxies' has been renamed to 'common-proxies'" common-proxies; # Added 2026-09-27
