From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tut: init at 0.0.2
Date: Tue, 24 Mar 2020 15:59:21 +0000
Message-ID: <83299.patch.4a464a58db0c@nixpkgs.nixlore.dev>
In-Reply-To: <83299@nixpkgs.nixlore.dev>
References: <83299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83299/commits/4a464a58db0c7f32bb3f5a10fc919100e059aa30
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/misc/tut/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/misc/tut/default.nix

diff --git a/pkgs/applications/misc/tut/default.nix b/pkgs/applications/misc/tut/default.nix
new file mode 100644
index 000000000000..c5be72fd4baf
--- /dev/null
+++ b/pkgs/applications/misc/tut/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "tut";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "RasmusLindroth";
+    repo = pname;
+    rev = version;
+    sha256 = "0c44mgkmjnfpf06cj63i6mscxcsm5cipm0l4n6pjxhc7k3qhgsfw";
+  };
+
+  modSha256 = "02xwf4l7860mfdbk8jikpf2g4p5ck760qnv1ka4qhxzizqqgcizv";
+
+  meta = with stdenv.lib; {
+    description = "TUI for Mastodon";
+    homepage = "https://github.com/RasmusLindroth/tut";
+    license = licenses.mit;
+    maintainers = [ maintainers.matthiasbeyer ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 064ff0724d03..5111de54a54a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7082,6 +7082,8 @@ in
 
   turses = callPackage ../applications/networking/instant-messengers/turses { };
 
+  tut = callPackage ../applications/misc/tut { };
+
   oysttyer = callPackage ../applications/networking/instant-messengers/oysttyer { };
 
   twilight = callPackage ../tools/graphics/twilight {
