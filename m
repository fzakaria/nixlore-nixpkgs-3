From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] doc/rust smaller language improvements
Date: Sun, 05 Mar 2017 09:11:06 +0000
Message-ID: <23510.patch.01e7df56b423@nixpkgs.nixlore.dev>
In-Reply-To: <23510@nixpkgs.nixlore.dev>
References: <23510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23510/commits/01e7df56b423acdf2d82a46dcfdfc96f4a8e9555
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.md | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
index 578f96d098f4..4a4ba3227d46 100644
--- a/doc/languages-frameworks/rust.md
+++ b/doc/languages-frameworks/rust.md
@@ -60,8 +60,7 @@ To install crates with nix there is also an experimental project called
 
 ## Using the Rust nightlies overlay
 
-Mozilla provides an overlay for nixpkgs which can be used to bring a nightly
-version of Rust into scope.
+Mozilla provides an overlay for nixpkgs to bring a nightly version of Rust into scope.
 This overlay can _also_ be used to install recent unstable or stable versions
 of Rust, if desired.
 
@@ -75,12 +74,13 @@ in the `~/.config/nixpkgs/overlays` directory.
     $ mkdir -p  ~/.config/nixpkgs/overlays
     $ ln -s $(pwd)/nixpkgs-mozilla/rust-overlay.nix ~/.config/nixpkgs/overlays/rust-overlay.nix
 
-Once installed, one can install the latest versions with the following command:
+The latest version can be installed with the following command:
 
     $ nix-env -Ai nixos.rustChannels.stable.rust
 
-Or use this attribute to build a nix-shell environment which pull the
-latest version of rust for you when you enter it.
+Or using the attribute with nix-shell:
+
+    $ nix-shell -p nixos.rustChannels.stable.rust
 
 To install the beta or nightly channel, "stable" should be substituted by
 "nightly" and "beta", or
