From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitqlient: init at 1.1.0
Date: Mon, 04 May 2020 02:13:11 +0000
Message-ID: <86706.patch.f1836038d876@nixpkgs.nixlore.dev>
In-Reply-To: <86706@nixpkgs.nixlore.dev>
References: <86706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86706/commits/f1836038d876544e34f9858e4126f524b55c935a
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gitqlient/default.nix  | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/version-management/gitqlient/default.nix

diff --git a/pkgs/applications/version-management/gitqlient/default.nix b/pkgs/applications/version-management/gitqlient/default.nix
new file mode 100644
index 000000000000..eb3f1063b625
--- /dev/null
+++ b/pkgs/applications/version-management/gitqlient/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, mkDerivation, fetchFromGitHub
+, qtbase, qmake
+}:
+
+with stdenv.lib;
+
+mkDerivation rec {
+  pname = "GitQlient";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "francescmm";
+    repo = "GitQlient";
+    rev = "v${version}";
+    sha256 = "048mmwx0nv7sb2cpwl1h8wqb4q7dcnkrrmhvq08yznylgdcgkgs1";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [ qtbase ];
+  nativeBuildInputs = [ qmake ];
+  installFlags = [ "INSTALL_ROOT=$(out)" ];
+
+  postInstall = ''
+    mv $out/homeless-shelter/GitQlient/bin $out/bin
+  '';
+
+  meta = {
+    homepage = "https://github.com/francescmm/GitQlient";
+    description = "GitQlient: Multi-platform Git client written with Qt";
+    license = licenses.lgpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ colemickens ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35ad62548bc8..7114092adc05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3776,6 +3776,8 @@ in
 
   gitaly = callPackage ../applications/version-management/gitlab/gitaly { };
 
+  gitqlient = qt5.callPackage ../applications/version-management/gitqlient { };
+
   gitstats = callPackage ../applications/version-management/gitstats { };
 
   gogs = callPackage ../applications/version-management/gogs { };
