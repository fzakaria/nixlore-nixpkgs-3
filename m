From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plume: init at 0.4.0-alpha-4
Date: Thu, 02 Apr 2020 08:26:16 +0000
Message-ID: <84088.patch.0fa4977e33a7@nixpkgs.nixlore.dev>
In-Reply-To: <84088@nixpkgs.nixlore.dev>
References: <84088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84088/commits/0fa4977e33a739ea07018713b36bc6a0f04a1a02
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plume/default.nix  | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/servers/plume/default.nix

diff --git a/pkgs/servers/plume/default.nix b/pkgs/servers/plume/default.nix
new file mode 100644
index 000000000000..fba9b6efc0c2
--- /dev/null
+++ b/pkgs/servers/plume/default.nix
@@ -0,0 +1,30 @@
+{ stdenv
+, fetchFromGitHub
+, rustPlatform
+, cmake
+, libzip
+, gnupg,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "plume";
+  version = "0.4.0-alpha-4";
+
+  src = fetchFromGitHub {
+    owner = "plume-org";
+    repo = "plume";
+    rev = version;
+    sha256 = "0ccf7ihpjg261r0znwaasrzakw3jwh5kw202px241bd2vqlf9cv5";
+  };
+
+  cargoSha256 = "1xdnmcvga048av7xfvvgd646q958kl1cw2a7i4m85gjvqq2mp96g";
+
+  meta = with stdenv.lib; {
+    description = "Serverless Information Tracker";
+    homepage = "https://joinplu.me";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ matthiasbeyer ];
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b080f3d3b819..9b257d040932 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23972,6 +23972,8 @@ in
 
   plover = recurseIntoAttrs (libsForQt5.callPackage ../applications/misc/plover { });
 
+  plume = callPackage ../servers/plume { };
+
   plugin-torture = callPackage ../applications/audio/plugin-torture { };
 
   polar-bookshelf = callPackage ../applications/misc/polar-bookshelf { };
