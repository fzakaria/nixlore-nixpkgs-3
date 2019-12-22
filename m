From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pms: init at 0.42
Date: Sun, 22 Dec 2019 20:54:38 +0000
Message-ID: <76188.patch.079045d30a74@nixpkgs.nixlore.dev>
In-Reply-To: <76188@nixpkgs.nixlore.dev>
References: <76188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76188/commits/079045d30a7446e3be7c428d5c287fc1bb129f78
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/audio/pms/default.nix | 31 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/audio/pms/default.nix

diff --git a/pkgs/applications/audio/pms/default.nix b/pkgs/applications/audio/pms/default.nix
new file mode 100644
index 000000000000..695998f10c07
--- /dev/null
+++ b/pkgs/applications/audio/pms/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, buildGoModule
+, fetchFromGitHub
+, go
+, ncurses
+}:
+
+buildGoModule rec {
+  pname = "pms";
+  version = "0.42";
+
+  src = fetchFromGitHub {
+    owner  = "ambientsound";
+    repo   = "pms";
+    rev    = version;
+    sha256 = "1ckfgmq7wk91fzhzimab47lypdba7084ynyqyx9z1jg1zjgs68nn";
+  };
+
+#  nativeBuildInputs = [ go ];
+
+  modSha256 = "01xbv4zfhii0g41cy0ycfpkkxw6nnd4ibavic6zqw30j476jnm2x";
+
+  meta = with stdenv.lib; {
+    description = "Practical Music Search is an interactive Vim-like console client for the Music Player Daemon";
+    homepage = https://ambientsound.github.io/pms/;
+    maintainers = with maintainers; [ matthiasbeyer ];
+    license = licenses.mit;
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab75e4dca42e..c409ee6cc0e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5822,6 +5822,8 @@ in
 
   pmacct = callPackage ../tools/networking/pmacct { };
 
+  pms = callPackage ../applications/audio/pms { };
+
   polygraph = callPackage ../tools/networking/polygraph { };
 
   progress = callPackage ../tools/misc/progress { };
