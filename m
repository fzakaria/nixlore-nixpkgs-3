From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meli: fix for aarch64
Date: Fri, 20 Sep 2019 21:28:22 +0000
Message-ID: <69169.patch.d1d00f1643a9@nixpkgs.nixlore.dev>
In-Reply-To: <69169@nixpkgs.nixlore.dev>
References: <69169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69169/commits/d1d00f1643a93b6cd5b35d6b594cdcb0f5f4be51
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/meli/cargo-lock.patch         | 94 -------------------
 .../networking/mailreaders/meli/default.nix   |  6 +-
 2 files changed, 2 insertions(+), 98 deletions(-)
 delete mode 100644 pkgs/applications/networking/mailreaders/meli/cargo-lock.patch

diff --git a/pkgs/applications/networking/mailreaders/meli/cargo-lock.patch b/pkgs/applications/networking/mailreaders/meli/cargo-lock.patch
deleted file mode 100644
index 70385b463f62..000000000000
--- a/pkgs/applications/networking/mailreaders/meli/cargo-lock.patch
+++ /dev/null
@@ -1,94 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 66f6d80..dd3fbd7 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -218,8 +218,8 @@ name = "debug_printer"
- version = "0.0.1"
- dependencies = [
-  "libc 0.2.59 (registry+https://github.com/rust-lang/crates.io-index)",
-- "melib 0.3.1",
-- "ui 0.3.1",
-+ "melib 0.3.2",
-+ "ui 0.3.2",
- ]
- 
- [[package]]
-@@ -495,19 +495,19 @@ dependencies = [
- 
- [[package]]
- name = "meli"
--version = "0.3.1"
-+version = "0.3.2"
- dependencies = [
-  "crossbeam 0.7.2 (registry+https://github.com/rust-lang/crates.io-index)",
-- "melib 0.3.1",
-+ "melib 0.3.2",
-  "nix 0.14.1 (registry+https://github.com/rust-lang/crates.io-index)",
-  "signal-hook 0.1.10 (registry+https://github.com/rust-lang/crates.io-index)",
-- "ui 0.3.1",
-+ "ui 0.3.2",
-  "xdg 2.2.0 (registry+https://github.com/rust-lang/crates.io-index)",
- ]
- 
- [[package]]
- name = "melib"
--version = "0.3.1"
-+version = "0.3.2"
- dependencies = [
-  "bincode 1.2.0 (registry+https://github.com/rust-lang/crates.io-index)",
-  "bitflags 1.1.0 (registry+https://github.com/rust-lang/crates.io-index)",
-@@ -525,7 +525,7 @@ dependencies = [
-  "serde 1.0.99 (registry+https://github.com/rust-lang/crates.io-index)",
-  "serde_derive 1.0.92 (registry+https://github.com/rust-lang/crates.io-index)",
-  "termion 1.5.2 (registry+https://github.com/rust-lang/crates.io-index)",
-- "text_processing 0.3.1",
-+ "text_processing 0.3.2",
-  "uuid 0.6.5 (registry+https://github.com/rust-lang/crates.io-index)",
-  "xdg 2.2.0 (registry+https://github.com/rust-lang/crates.io-index)",
- ]
-@@ -1081,15 +1081,15 @@ dependencies = [
- 
- [[package]]
- name = "testing"
--version = "0.3.1"
-+version = "0.3.2"
- dependencies = [
-- "melib 0.3.1",
-- "text_processing 0.3.1",
-+ "melib 0.3.2",
-+ "text_processing 0.3.2",
- ]
- 
- [[package]]
- name = "text_processing"
--version = "0.3.1"
-+version = "0.3.2"
- dependencies = [
-  "unicode-segmentation 1.3.0 (registry+https://github.com/rust-lang/crates.io-index)",
- ]
-@@ -1114,14 +1114,14 @@ dependencies = [
- 
- [[package]]
- name = "ui"
--version = "0.3.1"
-+version = "0.3.2"
- dependencies = [
-  "bincode 1.2.0 (registry+https://github.com/rust-lang/crates.io-index)",
-  "crossbeam 0.7.2 (registry+https://github.com/rust-lang/crates.io-index)",
-  "fnv 1.0.6 (registry+https://github.com/rust-lang/crates.io-index)",
-  "libc 0.2.59 (registry+https://github.com/rust-lang/crates.io-index)",
-  "linkify 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
-- "melib 0.3.1",
-+ "melib 0.3.2",
-  "mime_apps 0.2.0 (git+https://git.meli.delivery/meli/mime_apps)",
-  "nom 3.2.1 (registry+https://github.com/rust-lang/crates.io-index)",
-  "notify 4.0.12 (registry+https://github.com/rust-lang/crates.io-index)",
-@@ -1130,7 +1130,7 @@ dependencies = [
-  "serde_derive 1.0.92 (registry+https://github.com/rust-lang/crates.io-index)",
-  "serde_json 1.0.39 (registry+https://github.com/rust-lang/crates.io-index)",
-  "termion 1.5.2 (registry+https://github.com/rust-lang/crates.io-index)",
-- "text_processing 0.3.1",
-+ "text_processing 0.3.2",
-  "toml 0.5.3 (registry+https://github.com/rust-lang/crates.io-index)",
-  "unicode-segmentation 1.3.0 (registry+https://github.com/rust-lang/crates.io-index)",
-  "uuid 0.6.5 (registry+https://github.com/rust-lang/crates.io-index)",
diff --git a/pkgs/applications/networking/mailreaders/meli/default.nix b/pkgs/applications/networking/mailreaders/meli/default.nix
index 22f6e60296df..5fe004df505a 100644
--- a/pkgs/applications/networking/mailreaders/meli/default.nix
+++ b/pkgs/applications/networking/mailreaders/meli/default.nix
@@ -6,12 +6,10 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchgit {
     url = "https://git.meli.delivery/meli/meli.git";
-    rev = "${version}";
-    sha256 = "1rw6vm00aihnikpsm72lrx3svng6jfkyznwjg5xs9ffnqvix6pih";
+    rev = "51bb50abf38b4a6fc16acdb350fa3a889c6330da";
+    sha256 = "0d20ij8cqykpkvgxxg34hbpsprz0s0bhh5g8vqm68x11753qfhb7";
   };
 
-  cargoPatches = [ ./cargo-lock.patch ];
-
   cargoSha256 = "sha256:0zlml5pf5cdckxqqv811m4h88m5yg8df62ssd71djl1cw9syz63x";
 
   nativeBuildInputs = [ pkgconfig ];
