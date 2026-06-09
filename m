From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yfklog: init at 0.7.0
Date: Tue, 09 Jun 2026 11:55:27 +0000
Message-ID: <529899.patch.b7eff7dd39a5@nixpkgs.nixlore.dev>
In-Reply-To: <529899@nixpkgs.nixlore.dev>
References: <529899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529899/commits/b7eff7dd39a54708ca616d4b5e2e8646eea7253e
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yf/yfklog/package.nix | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/yf/yfklog/package.nix

diff --git a/pkgs/by-name/yf/yfklog/package.nix b/pkgs/by-name/yf/yfklog/package.nix
new file mode 100644
index 000000000000..73c0eb519409
--- /dev/null
+++ b/pkgs/by-name/yf/yfklog/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  perl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yfklog";
+  version = "0.7.0";
+
+  src = fetchurl {
+    url = "https://fkurz.net/ham/yfklog/yfklog-${finalAttrs.version}.tar.gz";
+    hash = "sha256-P18Iq7bPgC/zndPjyAsPQ0jO6I0H2Bi9MttRvYQNFmg=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  buildInputs = [
+    (perl.withPackages (
+      ps: with ps; [
+        Curses
+        DBDSQLite
+        DBI
+        IOSocketTimeout
+        NetTelnet
+        LWP
+      ]
+    ))
+  ];
+
+  #in upstream Makefile DESTDIR only need during installation
+  installFlags = [ "DESTDIR=$(out)" ];
+
+  #yfksubs.pl is installed as non-executable
+  postInstall = ''
+    chmod +x $out/share/yfklog/yfksubs.pl
+    patchShebangs $out/share/yfklog/yfksubs.pl
+    chmod 044 $out/share/yfklog/yfksubs.pl
+  '';
+
+  meta = {
+    description = "General purpose ham radio logbook";
+    homepage = "https://fkurz.net/ham/yfklog.html";
+    changelog = "https://fkurz.net/ham/yfklog/CHANGELOG";
+    mainProgram = "yfk";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+    platforms = lib.platforms.unix;
+  };
+})
