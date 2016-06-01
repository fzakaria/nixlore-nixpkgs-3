From: "Scott R. Parish" <srparish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comeonin: init at 2.4.0
Date: Wed, 01 Jun 2016 18:03:41 +0000
Message-ID: <15905.patch.5fc540e6d7f4@nixpkgs.nixlore.dev>
In-Reply-To: <15905@nixpkgs.nixlore.dev>
References: <15905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15905/commits/5fc540e6d7f42072dd38e1876e20c510afd9b7c2
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../beam-modules/comeonin/default.nix         | 22 +++++++++++++++++++
 pkgs/development/beam-modules/default.nix     |  1 +
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/beam-modules/comeonin/default.nix

diff --git a/pkgs/development/beam-modules/comeonin/default.nix b/pkgs/development/beam-modules/comeonin/default.nix
new file mode 100644
index 000000000000..c933bcb4ac73
--- /dev/null
+++ b/pkgs/development/beam-modules/comeonin/default.nix
@@ -0,0 +1,22 @@
+{stdenv, fetchFromGitHub, beamPackages }:
+
+beamPackages.buildMix {
+  name = "comeonin";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+      owner = "elixircnx";
+      repo = "comeonin";
+      rev = "a158b18e52fac1adc715d9b0f7cd6efe6336b73b";
+      sha256 = "0sw2zlpa391s31xna2kg6500bhcznwsmhpjydynkdbcswiy74nhx";
+  };
+
+  beamDeps = [ beamPackages.earmark beamPackages.ex_doc ];
+
+  meta = {
+    description = "Password hashing (bcrypt, pbkdf2_sha512) library for Elixir";
+    license = stdenv.lib.licenses.bsd;
+    homepage = "https://github.com/elixircnx/comeonin";
+    maintainers = with stdenv.lib.maintainers; [ ericbmerritt ];
+  };
+}
diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 1fd899c53c97..60bb00e4ec30 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -10,6 +10,7 @@ let
     buildMix = callPackage ./build-mix.nix {};
 
     ## Non hex packages
+    comeonin = callPackage ./comeonin {};
     hex = callPackage ./hex {};
     webdriver = callPackage ./webdriver {};
   };
