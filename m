From: "dawidsowa" <dawid_sowa@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ariang: init at 1.1.3
Date: Wed, 28 Aug 2019 11:30:36 +0000
Message-ID: <67616.patch.a295a5c85a72@nixpkgs.nixlore.dev>
In-Reply-To: <67616@nixpkgs.nixlore.dev>
References: <67616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67616/commits/a295a5c85a7218f68d4bb77c2a8defb7598235ea
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/ariang/default.nix | 25 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/servers/web-apps/ariang/default.nix

diff --git a/pkgs/servers/web-apps/ariang/default.nix b/pkgs/servers/web-apps/ariang/default.nix
new file mode 100644
index 000000000000..6b272c03d483
--- /dev/null
+++ b/pkgs/servers/web-apps/ariang/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl, unzip }:
+
+stdenv.mkDerivation rec {
+  pname = "ariang";
+  version = "1.1.3";
+
+  src = fetchurl {
+    url = "https://github.com/mayswind/AriaNg/releases/download/${version}/AriaNg-${version}.zip";
+    sha256 = "1hc6hz6a4l4qc8hgq08ihdcba8dkjki4cxc2kx22fy6dd67997f9";
+  };
+  sourceRoot = ".";
+  buildInputs = [ unzip ];
+
+  installPhase = ''
+    mkdir $out
+    cp -ra * $out/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Modern web frontend making aria2 easier to use";
+    license = licenses.mit;
+    homepage = "http://ariang.mayswind.net/";
+    maintainers = with maintainers; [ dawidsowa ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bbe2e49bc8f7..dc754027e5ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14480,6 +14480,8 @@ in
 
   archiveopteryx = callPackage ../servers/mail/archiveopteryx { };
 
+  ariang = callPackage ../servers/web-apps/ariang { };
+
   atlassian-confluence = callPackage ../servers/atlassian/confluence.nix { };
   atlassian-crowd = callPackage ../servers/atlassian/crowd.nix { };
   atlassian-jira = callPackage ../servers/atlassian/jira.nix { };
