From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stagit: init at 0.6
Date: Wed, 30 Aug 2017 08:04:05 +0000
Message-ID: <28735.patch.9ce794530e46@nixpkgs.nixlore.dev>
In-Reply-To: <28735@nixpkgs.nixlore.dev>
References: <28735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28735/commits/9ce794530e467da7cdcbfc03a6646fa7423340ac
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a git static site generator
---
 pkgs/development/tools/stagit/default.nix | 24 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/tools/stagit/default.nix

diff --git a/pkgs/development/tools/stagit/default.nix b/pkgs/development/tools/stagit/default.nix
new file mode 100644
index 000000000000..ad23ed7e9dc4
--- /dev/null
+++ b/pkgs/development/tools/stagit/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, libgit2, fetchgit }:
+
+stdenv.mkDerivation rec {
+  name = "stagit-${version}";
+  version = "0.6";
+
+  src = fetchgit {
+    url = git://git.codemadness.org/stagit;
+    rev = version;
+    sha256 = "1xwjdqkf5akxa66ak7chd9gna89kgbdzjrpx4ch7f770ycp2s5sr";
+  };
+
+  makeFlags = "PREFIX=$(out)";
+
+  buildInputs = [ libgit2 ];
+
+  meta = with stdenv.lib; {
+    description = "git static site generator";
+    homepage = https://git.codemadness.org/stagit/;
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ jb55 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65e4976a1c5a..9a1043268c93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1139,6 +1139,8 @@ with pkgs;
 
   staccato = callPackage ../tools/text/staccato { };
 
+  stagit = callPackage ../development/tools/stagit { };
+
   syscall_limiter = callPackage ../os-specific/linux/syscall_limiter {};
 
   syslogng = callPackage ../tools/system/syslog-ng { };
