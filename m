From: "wedens" <kirill.wedens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rofimoji: init at 2017-10-31
Date: Mon, 20 Jan 2020 15:14:45 +0000
Message-ID: <78110.patch.056117549f7c@nixpkgs.nixlore.dev>
In-Reply-To: <78110@nixpkgs.nixlore.dev>
References: <78110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78110/commits/056117549f7c0f8d3e2ea473eeb1a6effd705684
X-GitHub-Login: siers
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
index 1bb7da688439..be07e5d487a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21172,6 +21172,8 @@ in
 
   rofi-menugen = callPackage ../applications/misc/rofi-menugen { };
 
+  rofimoji = callPackage ../applications/misc/rofimoji { };
+
   rofi-systemd = callPackage ../tools/system/rofi-systemd { };
 
   rootlesskit = callPackage ../tools/virtualization/rootlesskit {};
