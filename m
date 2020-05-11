From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lite: init at 1.03
Date: Mon, 11 May 2020 09:20:19 +0000
Message-ID: <87589.patch.65e441dc63c0@nixpkgs.nixlore.dev>
In-Reply-To: <87589@nixpkgs.nixlore.dev>
References: <87589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87589/commits/65e441dc63c0248d79384faaed9fadb7ff20d507
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/lite/default.nix | 25 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/editors/lite/default.nix

diff --git a/pkgs/applications/editors/lite/default.nix b/pkgs/applications/editors/lite/default.nix
new file mode 100644
index 000000000000..2394dcb38927
--- /dev/null
+++ b/pkgs/applications/editors/lite/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, SDL2 }:
+
+stdenv.mkDerivation rec {
+  pname = "lite";
+  version = "1.03";
+
+  src = fetchFromGitHub {
+    owner = "rxi";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1h8z4fav5ns9sm92axs3k9v6jgkqq0vg9mixza14949blr426mlj";
+  };
+
+  buildInputs = [ SDL2 ];
+
+  buildPhase = "${stdenv.shell} build.sh";
+  installPhase = "install -Dm 755 lite $out/bin/lite";
+
+  meta = with stdenv.lib; {
+    description = "A lightweight text editor written in Lua";
+    homepage = "https://github.com/rxi/lite";
+    license = licenses.mit;
+    maintainers = with maintainers; [ filalex77 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5bbb7c49284..908e86fef48d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19710,6 +19710,8 @@ in
 
   linssid = libsForQt5.callPackage ../applications/networking/linssid { };
 
+  lite = callPackage ../applications/editors/lite { };
+
   lollypop = callPackage ../applications/audio/lollypop { };
 
   m32edit = callPackage ../applications/audio/midas/m32edit.nix {};
