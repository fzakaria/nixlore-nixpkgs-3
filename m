From: "wedens" <kirill.wedens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofimoji: init at 2017-10-31
Date: Thu, 03 Jan 2019 11:00:22 +0000
Message-ID: <53297.patch.be348aae46f4@nixpkgs.nixlore.dev>
In-Reply-To: <53297@nixpkgs.nixlore.dev>
References: <53297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53297/commits/be348aae46f4828018b65f1476f949d08a21ff5f
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofimoji/default.nix | 36 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/misc/rofimoji/default.nix

diff --git a/pkgs/applications/misc/rofimoji/default.nix b/pkgs/applications/misc/rofimoji/default.nix
new file mode 100644
index 000000000000..1ef85a617e12
--- /dev/null
+++ b/pkgs/applications/misc/rofimoji/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, lib, fetchFromGitHub, rofi, xdotool
+, xsel, python3, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "rofimoji";
+  version = "unstable-2017-10-31";
+
+  src = fetchFromGitHub {
+    owner = "fdw";
+    repo = "rofimoji";
+    rev = "8c2278b29b0f982936027022cab37e67d0811144";
+    sha256 = "18h901i1pqs3n4y3pl3aj5n0j694xlwrxrk742qy0mggh9r4djnc";
+  };
+
+  dontBuild = true;
+
+  buildInputs = [ python3 ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    install -vD rofimoji.py $out/bin/rofimoji
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/rofimoji \
+      --prefix PATH : ${lib.makeBinPath [ xdotool xsel ]}
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/fdw/rofimoji;
+    description = "A simple emoji picker for rofi";
+    license = licenses.mit;
+    maintainers = with maintainers; [ wedens ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c652ad936df..7f4cb4fef11d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19081,6 +19081,8 @@ in
 
   rofi-menugen = callPackage ../applications/misc/rofi-menugen { };
 
+  rofimoji = callPackage ../applications/misc/rofimoji { };
+
   rofi-systemd = callPackage ../tools/system/rofi-systemd { };
 
   rpcs3 = libsForQt5.callPackage ../misc/emulators/rpcs3 { };
