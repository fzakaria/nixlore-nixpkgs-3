From: "kayhide" <kayhide@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zplug: init at 2.4.2
Date: Mon, 12 Aug 2019 05:22:15 +0000
Message-ID: <66508.patch.7cae4bd5b419@nixpkgs.nixlore.dev>
In-Reply-To: <66508@nixpkgs.nixlore.dev>
References: <66508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66508/commits/7cae4bd5b4191975ba06da7f4544bc455e8f9e6f
X-GitHub-Login: kayhide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zplug/default.nix | 45 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/shells/zsh/zplug/default.nix

diff --git a/pkgs/shells/zsh/zplug/default.nix b/pkgs/shells/zsh/zplug/default.nix
new file mode 100644
index 000000000000..d224112b290e
--- /dev/null
+++ b/pkgs/shells/zsh/zplug/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  version = "2.4.2";
+  pname = "zplug";
+
+  src = fetchFromGitHub {
+    owner = "zplug";
+    repo = "zplug";
+    rev = version;
+    sha256 = "0hci1pbs3k5icwfyfw5pzcgigbh9vavprxxvakg1xm19n8zb61b3";
+  };
+
+  configurePhase = ''
+
+  '';
+
+  buildPhase = ''
+
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt
+    cp -r $src $out/opt/zplug
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A next-generation plugin manager for zsh";
+    longDescription = ''
+      ZPlug is a next-generation plugin manager for zsh.
+
+      To use zplug, add the following to your .zshrc:
+
+        export ZPLUG_HOME=$HOME/.zplug
+        source $(nix-env -q --out-path zplug | cut -d ' ' -f 3)/opt/zplug/init.zsh
+    '';
+    homepage = "https://zplug.sh/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kayhide ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d58cd634f461..3f032cdfafbc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7224,6 +7224,8 @@ in
   zpaq = callPackage ../tools/archivers/zpaq { };
   zpaqd = callPackage ../tools/archivers/zpaq/zpaqd.nix { };
 
+  zplug = callPackage ../shells/zsh/zplug { };
+
   zsh-autoenv = callPackage ../tools/misc/zsh-autoenv { };
 
   zsh-git-prompt = callPackage ../shells/zsh/zsh-git-prompt { };
