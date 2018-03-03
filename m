From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] mimic: init at 1.2.0.2
Date: Sat, 03 Mar 2018 14:20:06 +0000
Message-ID: <36248.patch.92198de23136@nixpkgs.nixlore.dev>
In-Reply-To: <36248@nixpkgs.nixlore.dev>
References: <36248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36248/commits/92198de23136b19de232ec55dd14d824f638a8a2
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mycroft/mimic.nix  | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/servers/mycroft/mimic.nix

diff --git a/pkgs/servers/mycroft/mimic.nix b/pkgs/servers/mycroft/mimic.nix
new file mode 100644
index 000000000000..0248a043c297
--- /dev/null
+++ b/pkgs/servers/mycroft/mimic.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
+, alsaLib, icu }:
+
+stdenv.mkDerivation rec {
+  name = "mycroft-mimic-${version}";
+  version = "1.2.0.2";
+
+  src = fetchFromGitHub {
+    owner  = "mycroftai";
+    repo   = "mimic";
+    rev    = version;
+    sha256 = "1wkpbwk88lsahzkc7pzbznmyy0lc02vsp0vkj8f1ags1gh0lc52j";
+  };
+
+  buildInputs = [ alsaLib icu ];
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Mycroft's TTS engine, based on CMU's Flite (Festival Lite)";
+    homepage = https://mimic.mycroft.ai;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a286f16ca241..18c5e412cf21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12281,6 +12281,8 @@ with pkgs;
 
   mlmmj = callPackage ../servers/mail/mlmmj { };
 
+  mimic = callPackage ../servers/mycroft/mimic.nix { };
+
   mycroft = callPackage ../servers/mycroft { };
 
   myserver = callPackage ../servers/http/myserver { };
