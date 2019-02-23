From: "Salar Rahmanian" <code@softinio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add tabnine package
Date: Sat, 23 Feb 2019 17:10:07 +0000
Message-ID: <56250.patch.0f1a34916f9c@nixpkgs.nixlore.dev>
In-Reply-To: <56250@nixpkgs.nixlore.dev>
References: <56250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56250/commits/0f1a34916f9c3878db14ff10ab920e50036015fc
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            |  5 +++
 pkgs/development/tools/tabnine/default.nix | 38 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 3 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/tools/tabnine/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3c8c936d93ac..c439d6c25eb3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4762,6 +4762,11 @@
     github = "snyh";
     name = "Xia Bin";
   };
+  softinio = {
+    email = "code@softinio.com";
+    github = "softinio";
+    name = "Salar Rahmanian";
+  };
   solson = {
     email = "scott@solson.me";
     github = "solson";
diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
new file mode 100644
index 000000000000..af0ed9f9ee7d
--- /dev/null
+++ b/pkgs/development/tools/tabnine/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchurl }:
+
+let
+  hashes = {
+    x86_64-linux   = "caa86a00d0ede8485bf855276ac1b2e411a5e99de612696b137ea3519a8e4967";
+    x86_64-darwin  = "eb5ceb534629dcf5d57640bf672ea0d94ac02e264209ab3a29e6bda8a44d3b8f";
+  };
+in
+stdenv.mkDerivation rec {
+  name = "tabnine-${version}";
+  version = "1.0.12";
+
+  platformString =
+    if stdenv.isDarwin then "x86_64-apple-darwin"
+    else if stdenv.isLinux then "x86_64-unknown-linux-gnu"
+    else throw "unsupported platform";
+
+  src = fetchurl {
+    url = "https://update.tabnine.com/${version}/${platformString}/TabNine";
+    sha256 = hashes.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  };
+
+  phases = "installPhase";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ${src} $out/bin/TabNine
+    chmod +x $out/bin/TabNine
+  '';
+
+  meta = with stdenv.lib; {
+    description = "TabNine is the all-language autocompleter. It uses machine learning to provide responsive, reliable, and relevant suggestions.";
+    homepage = https://tabnine.com/;
+    license = stdenv.lib.licenses.unfreeRedistributable;
+    maintainers = with maintainers; [ softinio ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 764a94081479..c175a52476f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8114,6 +8114,8 @@ in
 
   swiProlog = callPackage ../development/compilers/swi-prolog { };
 
+  tabnine = callPackage ../development/tools/tabnine { };
+
   tbb = callPackage ../development/libraries/tbb { };
 
   terra = callPackage ../development/compilers/terra {
