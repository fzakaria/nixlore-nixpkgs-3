From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meli: init at pre-alpha-0.3.2
Date: Fri, 20 Sep 2019 21:28:21 +0000
Message-ID: <69169.patch.5e648a87cd34@nixpkgs.nixlore.dev>
In-Reply-To: <69169@nixpkgs.nixlore.dev>
References: <69169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69169/commits/5e648a87cd34cff4d41736819d1b547c806ec58e
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/meli/cargo-lock.patch         | 94 +++++++++++++++++++
 .../networking/mailreaders/meli/default.nix   | 27 ++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 123 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/meli/cargo-lock.patch
 create mode 100644 pkgs/applications/networking/mailreaders/meli/default.nix

diff --git a/pkgs/applications/networking/mailreaders/meli/cargo-lock.patch b/pkgs/applications/networking/mailreaders/meli/cargo-lock.patch
new file mode 100644
index 000000000000..70385b463f62
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/meli/cargo-lock.patch
@@ -0,0 +1,94 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 66f6d80..dd3fbd7 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -218,8 +218,8 @@ name = "debug_printer"
+ version = "0.0.1"
+ dependencies = [
+  "libc 0.2.59 (registry+https://github.com/rust-lang/crates.io-index)",
+- "melib 0.3.1",
+- "ui 0.3.1",
++ "melib 0.3.2",
++ "ui 0.3.2",
+ ]
+ 
+ [[package]]
+@@ -495,19 +495,19 @@ dependencies = [
+ 
+ [[package]]
+ name = "meli"
+-version = "0.3.1"
++version = "0.3.2"
+ dependencies = [
+  "crossbeam 0.7.2 (registry+https://github.com/rust-lang/crates.io-index)",
+- "melib 0.3.1",
++ "melib 0.3.2",
+  "nix 0.14.1 (registry+https://github.com/rust-lang/crates.io-index)",
+  "signal-hook 0.1.10 (registry+https://github.com/rust-lang/crates.io-index)",
+- "ui 0.3.1",
++ "ui 0.3.2",
+  "xdg 2.2.0 (registry+https://github.com/rust-lang/crates.io-index)",
+ ]
+ 
+ [[package]]
+ name = "melib"
+-version = "0.3.1"
++version = "0.3.2"
+ dependencies = [
+  "bincode 1.2.0 (registry+https://github.com/rust-lang/crates.io-index)",
+  "bitflags 1.1.0 (registry+https://github.com/rust-lang/crates.io-index)",
+@@ -525,7 +525,7 @@ dependencies = [
+  "serde 1.0.99 (registry+https://github.com/rust-lang/crates.io-index)",
+  "serde_derive 1.0.92 (registry+https://github.com/rust-lang/crates.io-index)",
+  "termion 1.5.2 (registry+https://github.com/rust-lang/crates.io-index)",
+- "text_processing 0.3.1",
++ "text_processing 0.3.2",
+  "uuid 0.6.5 (registry+https://github.com/rust-lang/crates.io-index)",
+  "xdg 2.2.0 (registry+https://github.com/rust-lang/crates.io-index)",
+ ]
+@@ -1081,15 +1081,15 @@ dependencies = [
+ 
+ [[package]]
+ name = "testing"
+-version = "0.3.1"
++version = "0.3.2"
+ dependencies = [
+- "melib 0.3.1",
+- "text_processing 0.3.1",
++ "melib 0.3.2",
++ "text_processing 0.3.2",
+ ]
+ 
+ [[package]]
+ name = "text_processing"
+-version = "0.3.1"
++version = "0.3.2"
+ dependencies = [
+  "unicode-segmentation 1.3.0 (registry+https://github.com/rust-lang/crates.io-index)",
+ ]
+@@ -1114,14 +1114,14 @@ dependencies = [
+ 
+ [[package]]
+ name = "ui"
+-version = "0.3.1"
++version = "0.3.2"
+ dependencies = [
+  "bincode 1.2.0 (registry+https://github.com/rust-lang/crates.io-index)",
+  "crossbeam 0.7.2 (registry+https://github.com/rust-lang/crates.io-index)",
+  "fnv 1.0.6 (registry+https://github.com/rust-lang/crates.io-index)",
+  "libc 0.2.59 (registry+https://github.com/rust-lang/crates.io-index)",
+  "linkify 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
+- "melib 0.3.1",
++ "melib 0.3.2",
+  "mime_apps 0.2.0 (git+https://git.meli.delivery/meli/mime_apps)",
+  "nom 3.2.1 (registry+https://github.com/rust-lang/crates.io-index)",
+  "notify 4.0.12 (registry+https://github.com/rust-lang/crates.io-index)",
+@@ -1130,7 +1130,7 @@ dependencies = [
+  "serde_derive 1.0.92 (registry+https://github.com/rust-lang/crates.io-index)",
+  "serde_json 1.0.39 (registry+https://github.com/rust-lang/crates.io-index)",
+  "termion 1.5.2 (registry+https://github.com/rust-lang/crates.io-index)",
+- "text_processing 0.3.1",
++ "text_processing 0.3.2",
+  "toml 0.5.3 (registry+https://github.com/rust-lang/crates.io-index)",
+  "unicode-segmentation 1.3.0 (registry+https://github.com/rust-lang/crates.io-index)",
+  "uuid 0.6.5 (registry+https://github.com/rust-lang/crates.io-index)",
diff --git a/pkgs/applications/networking/mailreaders/meli/default.nix b/pkgs/applications/networking/mailreaders/meli/default.nix
new file mode 100644
index 000000000000..22f6e60296df
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/meli/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchgit, rustPlatform, pkgconfig, openssl, dbus }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "meli";
+  version = "pre-alpha-0.3.2";
+
+  src = fetchgit {
+    url = "https://git.meli.delivery/meli/meli.git";
+    rev = "${version}";
+    sha256 = "1rw6vm00aihnikpsm72lrx3svng6jfkyznwjg5xs9ffnqvix6pih";
+  };
+
+  cargoPatches = [ ./cargo-lock.patch ];
+
+  cargoSha256 = "sha256:0zlml5pf5cdckxqqv811m4h88m5yg8df62ssd71djl1cw9syz63x";
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ openssl dbus ];
+
+  meta = with stdenv.lib; {
+    description = "Experimental terminal mail client aiming for configurability and extensibility with sane defaults";
+    homepage = "https://meli.delivery";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ "0x4A6F" matthiasbeyer ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30944855831d..64efeefbd930 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19318,6 +19318,8 @@ in
 
   meld = callPackage ../applications/version-management/meld { };
 
+  meli = callPackage ../applications/networking/mailreaders/meli { };
+
   meme = callPackage ../applications/graphics/meme { };
 
   mcomix = callPackage ../applications/graphics/mcomix { };
